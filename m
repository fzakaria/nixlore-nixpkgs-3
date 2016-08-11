From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glibc-2.24 available upstream
Date: Thu, 11 Aug 2016 12:34:25 +0000
Message-ID: <17662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17662
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Glibc-2.24 is available upstream. It contains security fixes (most have been backported into nixpkgs:glibc-2.23).

I began the process of updating the derivation but face problems with updated locales build handeling in https://github.com/lancelotsix/nixpkgs/commit/599cdf79d8b5047b9550ddf252d7e3c83b734bf3.

I’ll be glad if anyone sees something obvious I missed to build the `glibc` and `glibLocales` derivations before I try to dive into glibc build system.

cc maintainer @edolstra 
### Steps to reproduce

```
$ nix-build -A glibc
…
.././scripts/mkinstalldirs /var/run/current-system/sw/lib/locale
mkdir -p -- /var/run/current-system/sw/lib/locale
mkdir: cannot create directory '/var': Permission denied
Makefile:157: recipe for target '/var/run/current-system/sw/lib/locale/locale.alias' failed
make[2]: *** [/var/run/current-system/sw/lib/locale/locale.alias] Error 1
make[2]: Leaving directory '/tmp/nix-build-glibc-2.24.drv-0/glibc-2.24/intl'
Makefile:214: recipe for target 'intl/subdir_install' failed
make[1]: *** [intl/subdir_install] Error 2
make[1]: Leaving directory '/tmp/nix-build-glibc-2.24.drv-0/glibc-2.24'
Makefile:12: recipe for target 'install' failed
make: *** [install] Error 2
builder for ‘/nix/store/239yngndbadn7wx9d0vxcp9lmnmssrzj-glibc-2.24.drv’ failed with exit code 2
error: build of ‘/nix/store/239yngndbadn7wx9d0vxcp9lmnmssrzj-glibc-2.24.drv’ failed
```
## Technical details
- System: 16.03.1111.f231b2b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: https://github.com/lancelotsix/nixpkgs/tree/update_glibc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17662
