From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Wed, 06 Jan 2021 16:05:56 +0000
Message-ID: <88006.c755390415@nixpkgs.nixlore.dev>
In-Reply-To: <88006@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#issuecomment-755390415
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under 'Editor -> Editor Settings... -> Mono -> Builds' there are two options for building Godot mono projects:
1. dotnet CLI (default)
2. msbuild

This package currently works with 'msbuild' but I haven't been able to get it to work with 'dotnet CLI'.

When I manually build from source in a pure nix shell (`nix-shell -E '(import <nixpkgs>{}).godot.override { withMono = true; }' --pure`) I can get both to work, but when building with `nix-build` or `nixos-rebuild` I get the following error:
```
MSBUILD : error MSB1021: Cannot create an instance of the logger. Bad IL format.
Switch: GodotTools.BuildLogger.GodotBuildLogger,/nix/store/bryyihwav4xpjh9pfrr3wi4h0cwfcm28-godot-3.2.3/bin/GodotSharp/Tools/GodotTools.BuildLogger.dll;/home/leroy/.local/share/godot/mono/build_logs/ec2dfe320f37ca72e3b227f70b743849_Debug
```
I noticed some differences between the dll produced in the with nix-build and manually under nix-shell:
nix-build:
```
File Name                       : GodotTools.BuildLogger.dll
Directory                       : /nix/store/79wqr0kcka5d7y7mbbb2ga3h83xzjc7s-godot-3.2.3/bin/GodotSharp/Tools
File Permissions                : r--r--r--
Image File Characteristics      : Executable, No line numbers, No symbols, Large address aware, 32-bit, No debug, DLL
Linker Version                  : 2.31
```
nix-shell:
```
File Name                       : GodotTools.BuildLogger.dll
Directory                       : bin/GodotSharp/Tools
File Permissions                : rw-r--r--
Image File Characteristics      : Executable, Large address aware, DLL
Linker Version                  : 48.0
```
So, I am still working on this one.
