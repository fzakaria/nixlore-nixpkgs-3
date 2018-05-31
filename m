From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 16:50:39 +0000
Message-ID: <41242.c393598762@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393598762
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still seems to break because it tries to download packages in the nix sandbox.
This means it won't build on hydra as it is.

```
Welcome to .NET Core!
---------------------
Learn more about .NET Core @ https://aka.ms/dotnet-docs. Use dotnet --help to see available commands or go to https://aka.ms/dotnet-cli-docs.
Telemetry
--------------
The .NET Core tools collect usage data in order to improve your experience. The data is anonymous and does not include command-line arguments. The data is collected by Microsoft and shared with the community.
You can opt out of telemetry by setting a DOTNET_CLI_TELEMETRY_OPTOUT environment variable to 1 using your favorite shell.
You can read more about .NET Core tools telemetry @ https://aka.ms/dotnet-cli-telemetry.
Configuring...
-------------------
A command is running to initially populate your local package cache, to improve restore speed and enable offline access. This command will take up to a minute to complete and will only happen once.
Decompressing 0%...1%...2%...3%...4%...5%...6%...7%...8%...9%...10%...11%...12%...13%...14%...15%...16%...17%...18%...19%...20%...21%...22%...23%...24%...25%...26%...27%...28%...29%...30%...31%...32%...33%...34%...35%...36%...37%...38%...39%...40%...41%...42%...43%...44%...45%...46%...47%...48%...49%...50%...51%...52%...53%...54%...55%...56%...57%...58%...59%...60%...61%...62%...63%...64%...65%...66%...67%...68%...69%...70%...71%...72%...73%...74%...75%...76%...77%...78%...79%...80%...81%...82%...83%...84%...85%...86%...87%...88%...89%...90%...91%...92%...93%...94%...95%...96%...97%...98%...99%...100% 5882 ms
Expanding 0%...1%...2%...3%...4%...5%...6%...7%...8%...9%...10%...11%...12%...13%...14%...15%...16%...17%...18%...19%...20%...21%...22%...23%...24%...25%...26%...27%...28%...29%...30%...31%...32%...33%...34%...35%...36%...37%...38%...39%...40%...41%...42%...43%...44%...45%...46%...47%...48%...49%...50%...51%...52%...53%...54%...55%...56%...57%...58%...59%...60%...61%...62%...63%...64%...65%...66%...67%...68%...69%...70%...71%...72%...73%...74%...75%...76%...77%...78%...79%...80%...81%...82%...83%...84%...85%...86%...87%...88%...89%...90%...91%...92%...93%...94%...95%...96%...97%...98%...99%...100% 12634 ms
/nix/store/x1802vh4p62vr0dqpmy4x1ch8bd2djxm-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/NuGet.targets(102,5): error : Unable to load the service index for source https://api.nuget.org/v3/index.json. [/build/PowerShell/src/powershell-unix/powershell-unix.csproj]
/nix/store/x1802vh4p62vr0dqpmy4x1ch8bd2djxm-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/NuGet.targets(102,5): error :   An error occurred while sending the request. [/build/PowerShell/src/powershell-unix/powershell-unix.csproj]
/nix/store/x1802vh4p62vr0dqpmy4x1ch8bd2djxm-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/NuGet.targets(102,5): error :   Couldn't resolve host name [/build/PowerShell/src/powershell-unix/powershell-unix.csproj]
Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1
At /build/PowerShell/build.psm1:2054 char:17
+                 throw $errorMessage
+                 ~~~~~~~~~~~~~~~~~~~
+ CategoryInfo          : OperationStopped: (Execution of { ...ith exit code 1:String) [], RuntimeException
+ FullyQualifiedErrorId : Execution of { dotnet restore $_ $RestoreArguments } by build.psm1: line 536 failed with exit code 1
builder for '/nix/store/3bjjgfv07fr6xpsq8haarw0f9jz0pi00-powershell-6.0.2.drv' failed with exit code 1
```
