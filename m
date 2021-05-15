From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sat, 15 May 2021 20:56:36 +0000
Message-ID: <17162.c841724150@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-841724150
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It built first time for me, although the Editor crashes on trying to create a C++ project with:
```
C++ project, max settings

Running /nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Binaries/DotNET/UnrealBuildTool.exe  -projectfiles -project="/home/oliver/documents/Unreal Projects/MyProject3/MyProject3.uproject" -game -engine -progress

Running Mono...

Fixing inconsistent case in filenames.
Running system mono, version: 5
/nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine /nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Binaries/Linux
Discovering modules, targets and source code for project...
While compiling /nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Intermediate/Build/BuildRules/UE4Rules.dll:
error CS0016: Could not write to file `UE4Rules'. Access to the path "/nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Intermediate/Build/BuildRules/UE4Rules.dll" is denied.
ERROR: Unable to compile source files.
```

Creating a Blueprint project *does* work, but gives the same error on trying to create a C++ class:
```
Running system mono, version: 5
/nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine /nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Binaries/Linux
Discovering modules, targets and source code for project...
While compiling /nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Intermediate/Build/BuildRules/UE4Rules.dll:
error CS0016: Could not write to file `UE4Rules'. Access to the path "/nix/store/vhw0na01x0rpjik1009cdzws58rj3fqa-ue4-4.26.2/share/UnrealEngine/Engine/Intermediate/Build/BuildRules/UE4Rules.dll" is denied.
ERROR: Unable to compile source files.
LogSlate: Window 'Message' being destroyed
Message dialog closed, result: Yes, title: Message, text: Successfully added class 'MyPawn', however you must recompile the 'MyProject4' module before it will appear in the Content Browser. Failed to generate project files.
Would you like to open the Output Log to see more details?
```
