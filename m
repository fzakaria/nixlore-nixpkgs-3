From: "loskutov" <loskutov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDB: doesn't build on darwin
Date: Sun, 13 Aug 2017 20:54:42 +0000
Message-ID: <28246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28246
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GDB build fails on Darwin while building libiberty, referencing `LONG_MIN` which appears to be unavailable

### Steps to reproduce
```
% nix-env -i gdb
installing ‘gdb-8.0’
<...>
checking for limits.h... no
<...>
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
<...>
clang -c -DHAVE_CONFIG_H -g -O2  -I. -I./../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -Wshadow=local -pedantic  -D_GNU_SOURCE ./fibheap.c -o fibheap.o
warning: unknown warning option '-Wshadow=local' [-Wunknown-warning-option]
./fibheap.c:220:30: error: use of undeclared identifier 'LONG_MIN'
  if (okey == key && okey != FIBHEAPKEY_MIN)
                             ^
./fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
./fibheap.c:261:36: error: use of undeclared identifier 'LONG_MIN'
  fibheap_replace_key (heap, node, FIBHEAPKEY_MIN);
                                   ^
./fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
1 warning and 2 errors generated.
make[2]: *** [Makefile:754: fibheap.o] Error 1
make[2]: Leaving directory '/private/var/folders/1d/hhr2whrs3ll_dlh_43g4727w0000gn/T/nix-build-gdb-8.0.drv-0/gdb-8.0/libiberty'
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS 10.12.6 (16G29)
* Nix version: (run `nix-env --version`)
1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre112229.e619ace733"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28246
