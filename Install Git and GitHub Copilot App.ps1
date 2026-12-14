<# 
.SYNOPSIS
Installs Git, GitHub CLI, and the GitHub Copilot Desktop App using winget.

.DESCRIPTION
A PowerShell script that checks for the presence of Git and GitHub CLI, installs them if they are missing, and then installs the GitHub Copilot Desktop App.

.EXAMPLE
From the PowerShell prompt run .\Install_Git_GitHub_Copilot.ps1

.NOTES
26-12-13 Assembled by Ramona Maxwell with Agentic assistance from Google Gemini https://pro.fuzioncloud.com/email-contact - Microsoft Public License (Ms-PL) USE AT YOUR OWN RISK, you assume all liability for your use of any code herein.

.LINK
[GitHub Documentation](https://docs.github.com)
#>

# --- Installation Functions ---

function Install-Git {
    try {
        if (Get-Command git -ErrorAction SilentlyContinue) {
            throw "Git is already installed."
        }
        Write-Host "Installing Git..." -ForegroundColor Cyan
        winget install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
    }
    catch {
        Write-Host $_ -ForegroundColor Green
    }
}

function Install-GitHubCLI {
    try {
        if (Get-Command gh -ErrorAction SilentlyContinue) {
            throw "GitHub CLI (gh) is already installed."
        }
        Write-Host "Installing GitHub CLI..." -ForegroundColor Cyan
        winget install --id GitHub.cli -e --source winget --accept-package-agreements --accept-source-agreements
    }
    catch {
        Write-Host $_ -ForegroundColor Green
    }
}

function Install-CopilotApp {
    try {
        $installed = winget list --id GitHub.CopilotApp --exact 2>$null | Select-String "GitHub.CopilotApp"
        if ($installed) {
            throw "GitHub Copilot App is already installed."
        }
        Write-Host "Installing GitHub Copilot App..." -ForegroundColor Cyan
        winget install --id GitHub.CopilotApp -e --source winget --accept-package-agreements --accept-source-agreements
    }
    catch {
        Write-Host $_ -ForegroundColor Green
    }
}

# --- Interactive Menu Loop ---

do {
    Write-Host "`n==========================================" -ForegroundColor White
    Write-Host "   GitHub Copilot Student Setup Menu" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor White
    Write-Host "1. Install Git"
    Write-Host "2. Install GitHub CLI (gh)"
    Write-Host "3. Install GitHub Copilot Desktop App"
    Write-Host "4. Install All Missing Items"
    Write-Host "Q. Quit"
    Write-Host "==========================================" -ForegroundColor White

    $choice = Read-Host "Select an option (1-4 or Q)"

    switch ($choice.ToUpper()) {
        '1' { Install-Git }
        '2' { Install-GitHubCLI }
        '3' { Install-CopilotApp }
        '4' {
            Install-Git
            Install-GitHubCLI
            Install-CopilotApp
        }
        'Q' {
            Write-Host "`nExiting setup. Remember to open a NEW PowerShell window so PATH changes take effect!" -ForegroundColor Yellow
        }
        default {
            Write-Host "Invalid selection. Please enter 1, 2, 3, 4, or Q." -ForegroundColor Red
        }
    }
} while ($choice.ToUpper() -ne 'Q')
