From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine-wow-*-staging fails to build
Date: Tue, 12 Apr 2016 13:44:45 +0000
Message-ID: <14627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14627
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

`$ nix-build -E 'with import <nixpkgs> {}; wineStaging.override { wineBuild = "wineWow"; }'`
## Technical details
- System: recent NixOS, sandboxed
- Nixpkgs version: current master, e.g. 48972763c86; it used to build on f9cae4f6dc8be7
- Example output:
```
gcc -m64 -c -o crypt_md4.o /tmp/nix-build-wine-wow-1.9.7-staging.drv-0/wine-1.9.7/dlls/advapi32/crypt_md4.c -I. \
  -I/tmp/nix-build-wine-wow-1.9.7-staging.drv-0/wine-1.9.7/dlls/advapi32 -I../../include \
  -I/tmp/nix-build-wine-wow-1.9.7-staging.drv-0/wine-1.9.7/include -D__WINESRC__ -D_ADVAPI32_ \
  -D_REENTRANT -fPIC -Wall -pipe -fno-strict-aliasing -Wdeclaration-after-statement -Wempty-body \
  -Wignored-qualifiers -Wstrict-prototypes -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -Wlogical-op -gdwarf-2 -gstrict-dwarf -g -O2
/tmp/nix-build-wine-wow-1.9.7-staging.drv-0/wine-1.9.7/dlls/advapi32/crypt_md4.c: In function 'MD4Update':
/tmp/nix-build-wine-wow-1.9.7-staging.drv-0/wine-1.9.7/dlls/advapi32/crypt_md4.c:134:1: internal compiler error: in choose_baseaddr, at config/i386/i386.c:10412
 }
 ^
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14627
