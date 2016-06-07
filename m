From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Both gccCrossStageStatic and gccCrossStageFinal don't build
Date: Tue, 07 Jun 2016 22:26:37 +0000
Message-ID: <16014.c224433534@nixpkgs.nixlore.dev>
In-Reply-To: <16014@nixpkgs.nixlore.dev>
References: <16014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16014#issuecomment-224433534
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error message when trying to build U-Boot. I can't find any recent changes to `stdenv/generic/default.nix` that would cause this. Allowing broken isn't the solution is it?

``` sh
while evaluating the attribute ‘ubootWandboard.crossDrv’ at /home/dvc/nixpkgs/pkgs/top-level/all-packages.nix:11296:41:
while evaluating the attribute ‘ubootWandboard’ at /home/dvc/nixpkgs/pkgs/misc/uboot/default.nix:97:3:
while evaluating ‘buildUBoot’ at /home/dvc/nixpkgs/pkgs/misc/uboot/default.nix:4:16, called from /home/dvc/nixpkgs/pkgs/misc/uboot/default.nix:97:20:
while evaluating ‘mkDerivation’ at /home/dvc/nixpkgs/pkgs/stdenv/adapters.nix:60:22, called from /home/dvc/nixpkgs/pkgs/misc/uboot/default.nix:10:12:
while evaluating ‘mkDerivation’ at /home/dvc/nixpkgs/pkgs/stdenv/generic/default.nix:95:5, called from /home/dvc/nixpkgs/pkgs/stdenv/adapters.nix:80:25:
while evaluating ‘throwEvalHelp’ at /home/dvc/nixpkgs/pkgs/stdenv/generic/default.nix:120:23, called from /home/dvc/nixpkgs/pkgs/stdenv/generic/default.nix:169:21:
Package ‘uboot-wandboard_defconfig-2016.01’ in ‘/home/dvc/nixpkgs/pkgs/misc/uboot/default.nix:46’ is not supported on ‘x86_64-linux’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```
