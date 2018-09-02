From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sun, 02 Sep 2018 01:44:06 +0000
Message-ID: <43680.c417898935@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417898935
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Tried to stumble my way through the links you sent... I was pretty unsuccessful! *This does not mean this PR is wrong*... I still don't know how to verify, especially verify the change for the copied `Microsoft.Common.props` file.

While in a checkout of this PR, I entered a shell:
```
 $ nix-shell -I nixpkgs=$PWD -p msbuild dotnet-sdk dotnetPackages.Nuget
```
Then, I tried the instructions [in the Eto quickstart (dotnet new)](https://github.com/picoe/Eto/wiki/Quick-Start#dotnet-new). This is where I'm uncertain of the results.

✂️ elided due to length
```
[nix-shell:~/tmp/nixpkgs/nixpkgs-PR43680]$ mkdir tmp
[nix-shell:~/tmp/nixpkgs/nixpkgs-PR43680]$ cd tmp/
[nix-shell:~/.../nixpkgs-PR43680/tmp]$ dotnet new -i "Eto.Forms.Templates::*"
 [...]
[nix-shell:~/.../nixpkgs-PR43680/tmp]$ dotnet new etoapp -sln -xm -m xaml
The template "Eto Application" was created successfully.
[nix-shell:~/.../nixpkgs-PR43680/tmp]$ nuget restore
MSBuild auto-detection: using msbuild version '4.0' from '/nix/store/nlazlrj5wnb52mh52zczb8gznn7mjl3v-mono-5.8.0.108/lib/mono/4.5'.


[nix-shell:~/.../nixpkgs-PR43680/tmp]$ msbuild
Microsoft (R) Build Engine version 15.6.0.0 ( Thu May 10 14:00:26 UTC 2018) for Mono
Copyright (C) Microsoft Corporation. All rights reserved.
Build started 2018-09-01 9:42:28 PM.
Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" on node 1 (default targets).
ValidateSolutionConfiguration:
  Building solution configuration "Debug|Any CPU".
Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (1) is building "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj" (2) on node 1 (default targets).
PrepareForBuild:
  Creating directory "bin/Debug/netstandard1.6/".
  Creating directory "obj/Debug/netstandard1.6/".
/nix/store/fx0cv0xr53m4kxw1fx2hh4k73qqvww71-msbuild-15.6/usr/lib/mono/msbuild/15.0/bin/Sdks/Microsoft.NET.Sdk/build/Microsoft.PackageDependencyResolution.targets(327,5): error : Assets file '/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/obj/project.assets.json' not found. Run a NuGet package restore to generate this file. [/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj]
  Build continuing because "ContinueOnError" on the task "ReportAssetsLogMessages" is set to "ErrorAndContinue".
/nix/store/fx0cv0xr53m4kxw1fx2hh4k73qqvww71-msbuild-15.6/usr/lib/mono/msbuild/15.0/bin/Sdks/Microsoft.NET.Sdk/build/Microsoft.PackageDependencyResolution.targets(167,5): error : Assets file '/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/obj/project.assets.json' not found. Run a NuGet package restore to generate this file. [/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj]
Done Building Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj" (default targets) -- FAILED.
Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (1) is building "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.Desktop/tmp.Desktop.csproj" (3) on node 1 (default targets).
PrepareForBuild:
  Creating directory "bin/Debug/net461/".
  Creating directory "obj/Debug/net461/".
Done Building Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.Desktop/tmp.Desktop.csproj" (default targets) -- FAILED.
Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (1) is building "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.XamMac/tmp.XamMac.csproj" (4) on node 1 (default targets).
/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.XamMac/tmp.XamMac.csproj(92,3): error MSB4019: The imported project "/nix/store/nlazlrj5wnb52mh52zczb8gznn7mjl3v-mono-5.8.0.108/lib/mono/xbuild/Xamarin/Mac/Xamarin.Mac.CSharp.targets" was not found. Confirm that the path in the <Import> declaration is correct, and that the file exists on disk.
Done Building Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.XamMac/tmp.XamMac.csproj" (default targets) -- FAILED.
Done Building Project "/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (default targets) -- FAILED.
Build FAILED.
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (default target) (1) ->
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj" (default target) (2) ->
(ReportAssetsLogMessages target) ->
  /nix/store/fx0cv0xr53m4kxw1fx2hh4k73qqvww71-msbuild-15.6/usr/lib/mono/msbuild/15.0/bin/Sdks/Microsoft.NET.Sdk/build/Microsoft.PackageDependencyResolution.targets(327,5): error : Assets file '/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/obj/project.assets.json' not found. Run a NuGet package restore to generate this file. [/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj]
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (default target) (1) ->
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj" (default target) (2) ->
(RunResolvePackageDependencies target) ->
  /nix/store/fx0cv0xr53m4kxw1fx2hh4k73qqvww71-msbuild-15.6/usr/lib/mono/msbuild/15.0/bin/Sdks/Microsoft.NET.Sdk/build/Microsoft.PackageDependencyResolution.targets(167,5): error : Assets file '/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/obj/project.assets.json' not found. Run a NuGet package restore to generate this file. [/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp/tmp.csproj]
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.sln" (default target) (1) ->
"/Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.XamMac/tmp.XamMac.csproj" (default target) (4) ->
  /Users/samuel/tmp/nixpkgs/nixpkgs-PR43680/tmp/tmp.XamMac/tmp.XamMac.csproj(92,3): error MSB4019: The imported project "/nix/store/nlazlrj5wnb52mh52zczb8gznn7mjl3v-mono-5.8.0.108/lib/mono/xbuild/Xamarin/Mac/Xamarin.Mac.CSharp.targets" was not found. Confirm that the path in the <Import> declaration is correct, and that the file exists on disk.
    0 Warning(s)
    3 Error(s)
Time Elapsed 00:00:00.93

```
There are three errors. I do not know the actual expected result, as I do not know about either .NET or Eto. This could be expected in a new project, but I'm thinking this shouldn't happen.

I'll ping again the mono maintainers people @thoughtpolice @obadz @vrthra for help in reviewing.

@leo60228 if you have an example transcript of what you're doing to verify, and lightly explain the steps, I could also boost my confidence in this PR following it.
