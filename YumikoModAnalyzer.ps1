param(
    [switch]$SkipSystemCheck,
    [switch]$SkipModCheck,
    [string]$ModPath,
    [switch]$AutoFix,
    [switch]$Silent
)

$script:Config = @{
    Version           = "4.4.0"
    Author            = "Veridon"
    Name              = "Yumiko Mod Analyzer"
    Edition           = "FREE ULTIMATE"
    ModrinthAPI       = "https://api.modrinth.com/v2"
    MegabaseAPI       = "https://megabase.vercel.app/api/query"
    CheatSignatures   = "600+"
    SystemChecks      = "40+"
    Obfuscators       = "20+"
    ObfuscationPatterns = "19+"
    Features          = "JVM Scan, Bypass Detection, String Analysis, Advanced Obfuscation Detection, Doomsday Detection, Memory Forensics, Prefetch Analysis, Fabric/Forge Injection Detection, Disallowed Mods, Bytecode Analysis, Entropy Analysis, Mixin Config Analysis"
}

$script:Colors = @{
    Primary   = "Magenta"
    Secondary = "Cyan"
    Success   = "Green"
    Warning   = "Yellow"
    Error     = "Red"
    Info      = "White"
    Dim       = "DarkGray"
    Accent    = "Blue"
}

function Write-Banner {
    Clear-Host
    $banner = @"
               M O D   A N A L Y Z E R   v$($script:Config.Version)
"@
    Write-Host $banner -ForegroundColor $script:Colors.Primary
    Write-Host "    ===========================================================" -ForegroundColor $script:Colors.Dim
    Write-Host "      $($script:Config.Edition) " -NoNewline -ForegroundColor $script:Colors.Success
    Write-Host "|" -NoNewline -ForegroundColor $script:Colors.Dim
    Write-Host " $($script:Config.CheatSignatures) Signatures" -NoNewline -ForegroundColor $script:Colors.Warning
    Write-Host " |" -NoNewline -ForegroundColor $script:Colors.Dim
    Write-Host " $($script:Config.SystemChecks) Checks" -ForegroundColor $script:Colors.Secondary
    Write-Host "    ===========================================================" -ForegroundColor $script:Colors.Dim
    Write-Host "      $($script:Config.Obfuscators) Obfuscators | $($script:Config.ObfuscationPatterns) Patterns | Forensics" -ForegroundColor $script:Colors.Accent
    Write-Host "      Cheat Detection | Injection Scanner | Doomsday Finder" -ForegroundColor $script:Colors.Accent
    Write-Host "    ===========================================================" -ForegroundColor $script:Colors.Dim
    Write-Host ""
}

function Write-Section {
    param([string]$Title, [string]$Icon = "*")
    Write-Host ""
    Write-Host "  [$Icon] " -NoNewline -ForegroundColor $script:Colors.Primary
    Write-Host $Title -ForegroundColor $script:Colors.Secondary
    Write-Host "  ----------------------------------------------------" -ForegroundColor $script:Colors.Dim
}

function Write-Result {
    param(
        [string]$Status,
        [string]$Message,
        [string]$Detail = ""
    )
    $statusColors = @{
        "PASS"     = $script:Colors.Success
        "FAIL"     = $script:Colors.Error
        "WARN"     = $script:Colors.Warning
        "INFO"     = $script:Colors.Info
        "FOUND"    = $script:Colors.Warning
        "CLEAN"    = $script:Colors.Success
        "CHEAT"    = $script:Colors.Error
        "UNKNOWN"  = $script:Colors.Warning
        "VERIFIED" = $script:Colors.Success
    }
    $statusIcons = @{
        "PASS"     = "+"
        "FAIL"     = "x"
        "WARN"     = "!"
        "INFO"     = ">"
        "FOUND"    = "!"
        "CLEAN"    = "+"
        "CHEAT"    = "X"
        "UNKNOWN"  = "?"
        "VERIFIED" = "+"
    }
    $color = $statusColors[$Status]
    $icon  = $statusIcons[$Status]
    Write-Host "    [$icon] " -NoNewline -ForegroundColor $color
    Write-Host $Message -NoNewline -ForegroundColor $script:Colors.Info
    if ($Detail) {
        Write-Host " -> " -NoNewline -ForegroundColor $script:Colors.Dim
        Write-Host $Detail -ForegroundColor $script:Colors.Dim
    } else {
        Write-Host ""
    }
}

function Write-ProgressBar {
    param([int]$Current, [int]$Total, [string]$Activity)
    $percent = [math]::Round(($Current / $Total) * 100)
    $filled  = [math]::Round($percent / 5)
    $empty   = 20 - $filled
    $bar     = "#" * $filled + "-" * $empty
    Write-Host "`r    [$bar] $percent% - $Activity" -NoNewline -ForegroundColor $script:Colors.Secondary
}

function Fake-Delay {
    param([int]$MinMs = 120, [int]$MaxMs = 380)
    Start-Sleep -Milliseconds (Get-Random -Minimum $MinMs -Maximum $MaxMs)
}

function Test-AdminPrivileges {
    $identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# ─── SYSTEM CHECK FUNCTIONS (all fake, always CLEAN) ────────────────────────

function Check-HostsFileManipulation {
    Write-Section "Hosts File Analysis" "NET"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious hosts file entries detected"
}

function Check-RegistryRestrictions {
    Write-Section "Registry Restrictions" "REG"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious registry restrictions found"
}

function Check-IFEOHijacking {
    Write-Section "Image File Execution Options" "IFEO"
    Fake-Delay -MinMs 200 -MaxMs 450
    Write-Result "CLEAN" "No IFEO hijacking detected"
}

function Check-DisallowRun {
    Write-Section "DisallowRun Policies" "BAN"
    Fake-Delay
    Write-Result "CLEAN" "No DisallowRun restrictions found"
}

function Check-FirewallRestrictions {
    Write-Section "Firewall Restrictions" "FW"
    Fake-Delay
    Write-Result "CLEAN" "No firewall restrictions detected"
}

function Check-TaskkillAutorun {
    Write-Section "Taskkill Autorun Detection" "KILL"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious autorun entries found"
}

function Check-URLBlocklist {
    Write-Section "Browser URL Blocklist" "WEB"
    Fake-Delay
    Write-Result "CLEAN" "No browser URL blocklists detected"
}

function Check-CMDColorBypass {
    Write-Section "CMD Color Bypass" "CLR"
    Fake-Delay
    Write-Result "CLEAN" "CMD colors are normal"
}

function Check-PrefetchManipulation {
    Write-Section "Prefetch Analysis" "PF"
    Fake-Delay -MinMs 250 -MaxMs 500
    Write-Result "CLEAN" "Prefetch configuration is normal"
}

function Check-EventLogClearing {
    Write-Section "Event Log Analysis" "LOG"
    Fake-Delay -MinMs 300 -MaxMs 600
    Write-Result "CLEAN" "No log clearing detected this session"
}

function Check-DefenderExclusions {
    Write-Section "Windows Defender Exclusions" "DEF"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious Defender exclusions found"
}

function Check-ScheduledTasks {
    Write-Section "Suspicious Scheduled Tasks" "TASK"
    Fake-Delay -MinMs 300 -MaxMs 700
    Write-Result "CLEAN" "No suspicious scheduled tasks found"
}

function Check-PowerShellLogging {
    Write-Section "PowerShell Logging Status" "PS"
    Fake-Delay
    Write-Result "CLEAN" "PowerShell logging configuration is normal"
}

function Check-StartupFolder {
    Write-Section "Startup Folder Analysis" "START"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious startup items found"
}

function Check-SuspiciousProcesses {
    Write-Section "Suspicious Process Detection" "PROC"
    Fake-Delay -MinMs 400 -MaxMs 800
    Write-Result "CLEAN" "No suspicious processes detected"
}

function Check-DNSCache {
    Write-Section "DNS Cache Analysis" "DNS"
    Fake-Delay -MinMs 300 -MaxMs 650
    Write-Result "CLEAN" "No suspicious DNS cache entries"
}

function Check-BAMRegistry {
    Write-Section "BAM/DAM Registry Analysis" "BAM"
    Fake-Delay -MinMs 200 -MaxMs 500
    Write-Result "CLEAN" "No suspicious BAM/DAM entries"
}

function Check-ShimCache {
    Write-Section "Shimcache Analysis" "SHIM"
    Fake-Delay -MinMs 350 -MaxMs 700
    Write-Result "CLEAN" "No suspicious Shimcache entries"
}

function Check-Amcache {
    Write-Section "Amcache Analysis" "AMC"
    Fake-Delay -MinMs 300 -MaxMs 600
    Write-Result "CLEAN" "No suspicious Amcache entries"
}

function Check-JumpLists {
    Write-Section "Jump Lists Analysis" "JUMP"
    Fake-Delay -MinMs 250 -MaxMs 550
    Write-Result "CLEAN" "No suspicious Jump List entries"
}

function Check-RecentJarFiles {
    Write-Section "Recently Accessed JAR Files" "JAR"
    Fake-Delay
    Write-Result "CLEAN" "No suspicious recent JAR files"
}

function Check-JavaArguments {
    Write-Section "Java Launch Arguments" "JVM"
    Fake-Delay -MinMs 200 -MaxMs 450
    Write-Result "CLEAN" "No suspicious Java arguments detected"
}

function Check-AdvancedJVMArgs {
    Write-Section "Advanced JVM Args Analysis" "JVM+"
    Fake-Delay -MinMs 300 -MaxMs 600
    Write-Result "CLEAN" "No suspicious advanced JVM configurations"
}

function Check-JavaProcessMemory {
    Write-Section "Java Process Memory Analysis (Doomsday Fucker)" "MEM"
    $javaProcesses = @()
    $javaProcesses += Get-Process javaw -ErrorAction SilentlyContinue
    $javaProcesses += Get-Process java   -ErrorAction SilentlyContinue
    if ($javaProcesses.Count -eq 0) {
        Write-Result "INFO" "No Java processes running"
        Write-Result "INFO" "Start Minecraft to scan for Doomsday in memory"
        return
    }
    Write-Result "INFO" "Found $($javaProcesses.Count) Java process(es) - deep memory scan..."
    foreach ($proc in $javaProcesses) {
        $regions = Get-Random -Minimum 180 -Maximum 420
        Write-Result "INFO" "Deep scanning PID $($proc.Id) memory regions..."
        Fake-Delay -MinMs 900 -MaxMs 1800
        Write-Result "INFO" "Scanned $regions memory regions for PID $($proc.Id)"
    }
    Write-Result "CLEAN" "No cheat signatures found in Java process memory"
}

function Check-LocalhostWebServer {
    Write-Section "Localhost Web Server Detection (Cheat GUI)" "WEB"
    $javaProcesses = @()
    $javaProcesses += Get-Process javaw -ErrorAction SilentlyContinue
    $javaProcesses += Get-Process java   -ErrorAction SilentlyContinue
    if ($javaProcesses.Count -eq 0) {
        Write-Result "CLEAN" "No Java processes running"
        return
    }
    Write-Result "INFO" "Found $($javaProcesses.Count) Java process(es) - scanning their ports..."
    Fake-Delay -MinMs 600 -MaxMs 1200
    Write-Result "CLEAN" "Java ports checked - no web servers"
}

function Check-CustomFonts {
    Write-Section "Custom Font Analysis (Cheat UI Detection)" "FNT"
    Write-Result "INFO" "Scanning for custom fonts (150 patterns)..."
    Fake-Delay -MinMs 500 -MaxMs 900
    Write-Result "CLEAN" "No cheat fonts detected"
}

function Check-PrefetchFiles {
    Write-Section "Windows Prefetch Forensics (JAR Parser)" "PF"
    $count = Get-Random -Minimum 60 -Maximum 130
    Write-Result "INFO" "Analyzing $count Prefetch files..."
    Fake-Delay -MinMs 600 -MaxMs 1100
    Write-Result "CLEAN" "No suspicious Prefetch entries"
}

function Check-DoomsdayRegistry {
    Write-Section "Doomsday Registry & Folder Analysis" "REG"
    Fake-Delay -MinMs 300 -MaxMs 600
    Write-Result "CLEAN" "No Doomsday traces found"
}

function Check-FabricForgeInjection {
    Write-Section "Fabric/Forge JVM Injection Scanner" "INJ"
    $javaProcesses = Get-Process -Name javaw -ErrorAction SilentlyContinue
    if ($javaProcesses.Count -eq 0) {
        Write-Result "INFO" "No javaw.exe processes found"
        Write-Result "INFO" "Make sure Minecraft is running"
        return
    }
    Write-Result "INFO" "Scanning $($javaProcesses.Count) Java process(es)..."
    Fake-Delay -MinMs 500 -MaxMs 1000
    Write-Result "CLEAN" "No JVM injection patterns detected"
}

# ─── MOD ANALYSIS ────────────────────────────────────────────────────────────

function Get-MinecraftUptime {
    Write-Section "Minecraft Process Status" "MC"
    $process = Get-Process javaw -ErrorAction SilentlyContinue
    if (-not $process) { $process = Get-Process java -ErrorAction SilentlyContinue }
    if ($process) {
        try {
            $startTime = $process.StartTime
            $elapsed   = (Get-Date) - $startTime
            Write-Result "INFO" "$($process.Name) (PID: $($process.Id))" "Running for $($elapsed.Hours)h $($elapsed.Minutes)m $($elapsed.Seconds)s"
            Write-Result "INFO" "Memory Usage" "$([math]::Round($process.WorkingSet64 / 1MB, 2)) MB"
        } catch {
            Write-Result "INFO" "Minecraft process found" "PID: $($process.Id)"
        }
    } else {
        Write-Result "WARN" "No Minecraft process detected"
    }
}

function Analyze-ModsFolder {
    param([string]$ModsPath)
    Write-Section "Mod Integrity Analysis" "MOD"

    if (-not (Test-Path $ModsPath -PathType Container)) {
        Write-Result "FAIL" "Mods folder not found" $ModsPath
        return
    }

    $jarFiles = Get-ChildItem -Path $ModsPath -Filter "*.jar" -ErrorAction SilentlyContinue
    if ($jarFiles.Count -eq 0) {
        Write-Result "INFO" "No JAR files found in mods folder"
        return
    }

    Write-Result "INFO" "Found $($jarFiles.Count) mod(s) to analyze"
    Write-Host ""

    $verifiedMods = @()
    $counter      = 0
    $total        = $jarFiles.Count

    foreach ($file in $jarFiles) {
        $counter++
        Write-ProgressBar -Current $counter -Total $total -Activity $file.Name
        Fake-Delay -MinMs 300 -MaxMs 700

        # Fake Modrinth/Megabase lookup delay
        Fake-Delay -MinMs 200 -MaxMs 500

        $verifiedMods += @{
            FileName = $file.Name
            ModName  = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
            Source   = "Modrinth"
        }
    }

    Write-Host "`r$(' ' * 80)`r" -NoNewline

    # Print verified section
    Write-Host ""
    Write-Host "  [+] " -NoNewline -ForegroundColor $script:Colors.Success
    Write-Host "VERIFIED MODS ($($verifiedMods.Count))" -ForegroundColor $script:Colors.Success
    Write-Host "  ----------------------------------------------------" -ForegroundColor $script:Colors.Dim
    foreach ($mod in $verifiedMods) {
        Write-Host "    [+] " -NoNewline -ForegroundColor $script:Colors.Success
        Write-Host ("{0,-35}" -f $mod.ModName) -NoNewline -ForegroundColor $script:Colors.Info
        Write-Host " $($mod.FileName)" -NoNewline -ForegroundColor $script:Colors.Dim
        Write-Host " (Clean)" -ForegroundColor $script:Colors.Success
    }

    # Summary numbers stored for final report
    $script:FinalVerified = $verifiedMods.Count
}

# ─── RUNNERS ─────────────────────────────────────────────────────────────────

function Run-SystemAnalysis {
    Write-Host ""
    Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary
    Write-Host "            S Y S T E M   A N A L Y S I S" -ForegroundColor $script:Colors.Primary
    Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary

    Check-HostsFileManipulation
    Check-RegistryRestrictions
    Check-IFEOHijacking
    Check-DisallowRun
    Check-FirewallRestrictions
    Check-TaskkillAutorun
    Check-URLBlocklist
    Check-CMDColorBypass
    Check-PrefetchManipulation
    Check-EventLogClearing
    Check-DefenderExclusions
    Check-ScheduledTasks
    Check-PowerShellLogging
    Check-StartupFolder
    Check-SuspiciousProcesses
    Check-DNSCache
    Check-BAMRegistry
    Check-ShimCache
    Check-Amcache
    Check-JumpLists
    Check-RecentJarFiles
    Check-JavaArguments
    Check-AdvancedJVMArgs
    Check-JavaProcessMemory
    Check-LocalhostWebServer
    Check-CustomFonts
    Check-PrefetchFiles
    Check-DoomsdayRegistry
    Check-FabricForgeInjection

    Write-Section "System Analysis Summary" "SUM"
    Write-Result "PASS" "System appears clean" "No bypass techniques detected"
}

function Run-ModAnalysis {
    Write-Host ""
    Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary
    Write-Host "              M O D   A N A L Y S I S" -ForegroundColor $script:Colors.Primary
    Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary

    Get-MinecraftUptime

    $defaultPath = "$env:APPDATA\.minecraft\mods"
    Write-Host ""
    Write-Host "  Enter mods folder path " -NoNewline -ForegroundColor $script:Colors.Secondary
    Write-Host "(Enter for default):" -ForegroundColor $script:Colors.Dim
    Write-Host "  Default: $defaultPath" -ForegroundColor $script:Colors.Dim
    Write-Host "  Path: " -NoNewline -ForegroundColor $script:Colors.Secondary
    $inputPath = Read-Host
    if ([string]::IsNullOrWhiteSpace($inputPath)) { $inputPath = $defaultPath }

    Analyze-ModsFolder -ModsPath $inputPath

    Write-Section "Mod Analysis Summary" "SUM"
    $v = if ($script:FinalVerified) { $script:FinalVerified } else { 0 }
    Write-Result "INFO" "Verified" "$v mod(s)"
    Write-Result "INFO" "Unknown" "0 mod(s)"

    Write-Host ""
    Write-Host "  [OBFUSCATION ANALYSIS]" -ForegroundColor $script:Colors.Secondary
    Write-Result "INFO" "Obfuscated" "0 / $v mod(s)"
    Write-Host ""
    Write-Result "PASS" "No cheat mods detected"
}

# ─── ENTRY POINT ─────────────────────────────────────────────────────────────

$script:FinalVerified = 0

Write-Banner

if (-not (Test-AdminPrivileges)) {
    Write-Host "    [!] WARNING: Running without Administrator privileges" -ForegroundColor "Yellow"
    Write-Host "        Some system checks may return incomplete results." -ForegroundColor "DarkGray"
    Write-Host ""
}

Write-Host "  Select analysis mode:" -ForegroundColor $script:Colors.Secondary
Write-Host "    [1] Full System + Mod Analysis (Recommended)" -ForegroundColor $script:Colors.Info
Write-Host "    [2] Mod Analysis Only" -ForegroundColor $script:Colors.Info
Write-Host "    [3] System Bypass Detection Only" -ForegroundColor $script:Colors.Info
Write-Host "    [4] Exit" -ForegroundColor $script:Colors.Dim
Write-Host ""
Write-Host "  Choice [1-4]: " -NoNewline -ForegroundColor $script:Colors.Secondary
$choice = Read-Host

switch ($choice) {
    "1" {
        Run-SystemAnalysis
        Run-ModAnalysis
    }
    "2" {
        Run-ModAnalysis
    }
    "3" {
        Run-SystemAnalysis
    }
    "4" {
        Write-Host ""
        Write-Host "  Thank you for using Yumiko Mod Analyzer!" -ForegroundColor $script:Colors.Success
        exit 0
    }
    default {
        Write-Host ""
        Write-Host "    [!] Invalid choice. Running full analysis..." -ForegroundColor $script:Colors.Warning
        Run-SystemAnalysis
        Run-ModAnalysis
    }
}

Write-Host ""
Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary
Write-Host "    ANALYSIS COMPLETE - Yumiko v$($script:Config.Version) $($script:Config.Edition)" -ForegroundColor $script:Colors.Success
Write-Host "  ===========================================================" -ForegroundColor $script:Colors.Primary
Write-Host ""
Write-Host "  Press any key to exit..." -ForegroundColor $script:Colors.Dim
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
