From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 16:48:55 +0000
Message-ID: <41242.c393598224@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393598224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41242&attempt_id=13d91a80-861b-4ab2-9e86-b2ab8f66ec6d)

Attempted: powershell

Partial log (click to expand)
```
/nix/store/x1802vh4p62vr0dqpmy4x1ch8bd2djxm-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/NuGet.targets(102,5): error :   Couldn't resolve host name [/build/PowerShell/src/powershell-unix/powershell-unix.csproj]
Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1
At /build/PowerShell/build.psm1:2054 char:17
+                 throw $errorMessage
+                 ~~~~~~~~~~~~~~~~~~~
+ CategoryInfo          : OperationStopped: (Execution of { ...ith exit code 1:String) [], RuntimeException
+ FullyQualifiedErrorId : Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1

builder for '/nix/store/vnr857bxrwqg8pawsgcp6mc19rs16qf4-powershell-6.0.2.drv' failed with exit code 1
error: build of '/nix/store/vnr857bxrwqg8pawsgcp6mc19rs16qf4-powershell-6.0.2.drv' failed
```
