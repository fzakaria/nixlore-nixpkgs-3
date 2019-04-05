From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:29:23 +0000
Message-ID: <58997.c480210552@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480210552
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build `gettext` i see the following now:

```
error: while evaluating the attribute 'builder' of the derivation 'gettext-0.19.8.1' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/development/libraries/gettext/default.nix:4:3:
while evaluating the attribute 'shell' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/stdenv/generic/default.nix:103:14:
while evaluating the attribute 'shell' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/cc-wrapper/default.nix:84:3:
while evaluating 'getOutput' at /home/andi/dev/nixos/nixpkgs-58997/lib/attrsets.nix:464:23, called from /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/cc-wrapper/default.nix:84:11:
while evaluating the attribute 'depsBuildBuild' of the derivation 'bash-4.4-p23' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/shells/bash/4.4.nix:23:3:
while evaluating the attribute 'cc' of the derivation 'bootstrap-stage4-gcc-wrapper-7.4.0' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/cc-wrapper/default.nix:77:3:
while evaluating the attribute 'buildInputs' of the derivation 'gcc-7.4.0' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/development/compilers/gcc/7/default.nix:138:3:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'libelf-0.8.13' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/development/libraries/libelf/default.nix:6:3:
while evaluating the attribute 'patches' of the derivation 'gettext-0.19.8.1' at /home/andi/dev/nixos/nixpkgs-58997/pkgs/development/libraries/gettext/default.nix:4:3:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/fetchpatch/default.nix:8:1, called from /home/andi/dev/nixos/nixpkgs-58997/pkgs/development/libraries/gettext/default.nix:13:6:
anonymous function at /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta', at /home/andi/dev/nixos/nixpkgs-58997/pkgs/build-support/fetchpatch/default.nix:10:1
```
