From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling gdb with armv7l-unknown-linux-gnueabi fails
Date: Tue, 20 Nov 2018 19:30:17 +0000
Message-ID: <50853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50853
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
sean@kodenine ~/d/jira> nix build -f '<nixpkgs>' --arg crossSystem '{ config = "armv7l-unknown-linux-gnueabi"; }' gdb
[1/1/18 built, 38 copied (246.8/246.9 MiB), 231.8 MiB DL] building armv7l-unknown-linux-gnueabi-binutils-2.30 (buildPh[1/1/18 built, 38 copied (246.8/246.9 Mibuilder for '/nix/store/rg8c8vgzjf7ara1z4p8z4cwrlfn76ffx-gdb-8.1.1-armv7l-unknown-linux-gnueabi.drv' failed with exit code 2; last 10 log lines:
  mv: cannot stat 'chw14407': No such file or directory
  ./chew -f ./doc.str < ./../aoutx.h >aoutx.tmp
  /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: ./chew: No such file or directory
  make[3]: *** [Makefile:848: aoutx.stamp] Error 127
  make[3]: Leaving directory '/build/gdb-8.1.1/bfd/doc'
  make[2]: *** [Makefile:1748: info-recursive] Error 1
  make[2]: Leaving directory '/build/gdb-8.1.1/bfd'
  make[1]: *** [Makefile:2688: all-bfd] Error 2
  make[1]: Leaving directory '/build/gdb-8.1.1'
  make: *** [Makefile:850: all] Error 2
[17 built (1 failed), 38 copied (246.8 MiB), 231.8 MiB DL]
error: build of '/nix/store/rg8c8vgzjf7ara1z4p8z4cwrlfn76ffx-gdb-8.1.1-armv7l-unknown-linux-gnueabi.drv' failed
```
### Steps to reproduce

See above.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1373.50fb6820759 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1373.50fb6820759"`
 - channels(sean): `"nixpkgs-19.03pre154023.89b618771ad, vertiv"`
 - nixpkgs: `/home/sean/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50853
