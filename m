From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exfat-nofuse: does not build on aarch64
Date: Mon, 13 Nov 2017 09:14:03 +0000
Message-ID: <31595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31595
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build `exfat-nofuse` on aarch64 results in:
```
fatal error: ../../arm/include/asm/opcodes.h: No such file or directory
 #include <../../arm/include/asm/opcodes.h>
```
(see hydra https://hydra.nixos.org/build/63839331/nixlog/1 )

If somebody could give a hint on how to fix this or saw similar issues in other packages i'd love to make this work again. Main issue is that i essentially get 5 mails from hydra every now and then which state "exfat-nofuse build failed"

### Steps to reproduce

on `aarch64` (raspi3 for example)
```
nix-shell -p linuxPackages_4_9.exfat-nofuse
```
## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.13.5, stockholm/NixOS, unknown/18.03.git.809cf38 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre-git"`
 - nixpkgs: `/var/src/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31595
