From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mingw: mcfgthreads is broken
Date: Wed, 08 Apr 2020 21:49:57 +0000
Message-ID: <84754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84754
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
x86_64-pc-mingw32-gcc: error: unrecognized command line option '-municode'
make: *** [Makefile:1485: .pch.h.gch] Error 1
builder for '/nix/store/2kvqfp9dcvlmm2fnvwr813mp02adsz9d-mcfgthreads-git-x86_64-pc-mingw32.drv' failed with exit code 2
```
**To Reproduce**
```
$ nix-shell -p '(import <nixpkgs> { crossSystem = { config = "x86_64-pc-mingw"; libc = "msvcrt"; }; }).hello'
```
Reproduced on both 19.09 and master as of writing.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.114, NixOS, 19.09.2370.e10c65cdb35 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2370.e10c65cdb35"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84754
