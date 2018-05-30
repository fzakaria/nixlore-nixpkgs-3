From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Wed, 30 May 2018 20:15:50 +0000
Message-ID: <41242.rc191908070@nixpkgs.nixlore.dev>
In-Reply-To: <41242.rc191902429@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.rc191902429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r191908070
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  
> +  src = fetchgit {
> +    url = "https://github.com/PowerShell/PowerShell.git";
> +    rev = "v${version}";
> +    sha256 = "0hhh33cdfs29gy73p6bp56nqqv3cr3x9r3j7ib6141arp5yn0kxf";
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    deepClone = true;

Without `deepClone`, I get this error during the build:

```
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.Commands.Management/Microsoft.PowerShell.Commands.Management.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.Commands.Utility/Microsoft.PowerShell.Commands.Utility.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.ConsoleHost/Microsoft.PowerShell.ConsoleHost.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.Security/Microsoft.PowerShell.Security.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/System.Management.Automation/System.Management.Automation.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.CoreCLR.Eventing/Microsoft.PowerShell.CoreCLR.Eventing.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.SDK/Microsoft.PowerShell.SDK.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/Microsoft.PowerShell.PSReadLine/Microsoft.PowerShell.PSReadLine.csproj]
/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/PowerShell.Common.props(17,5): error MSB3073: The command "git describe --abbrev=60 --long" exited with code 128. [/tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/src/powershell-unix/powershell-unix.csproj]
Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1
At /tmp/nix-build-powershell-6.0.2.drv-0/PowerShell/build.psm1:2054 char:17
+                 throw $errorMessage
+                 ~~~~~~~~~~~~~~~~~~~
+ CategoryInfo          : OperationStopped: (Execution of { ...ith exit code 1:String) [], RuntimeException
+ FullyQualifiedErrorId : Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1
```
