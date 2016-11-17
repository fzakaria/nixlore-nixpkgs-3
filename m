From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsepol-2.4 does not build on OS X
Date: Thu, 17 Nov 2016 00:16:08 +0000
Message-ID: <20487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20487
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libsepol-2.4 does not build on OS X with the following error:

```
building path(s) ‘/nix/store/xkb2qx41m2z7rsh0c3q9l8m9wg92njif-libsepol-2.4’
unpacking sources
unpacking source archive /nix/store/158afsd4pgxqsgpzshz4j223d12d5nd3-libsepol-2.4.tar.gz
source root is libsepol-2.4
setting SOURCE_DATE_EPOCH to timestamp 1422887890 of file libsepol-2.4/utils/chkcon.c
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/1q80y67mh1w7dny26p2f7y7msk8j7a1k-bash-4.3-p46/bin/bash  PREFIX=/nix/store/xkb2qx41m2z7rsh0c3q9l8m9wg92njif-libsepol-2.4 DESTDIR=/nix/store/xkb2qx41m2z7rsh0c3q9l8m9wg92njif-libsepol-2.4  
make -C src 
make[1]: Entering directory '/private/var/folders/my/71d693qj5szdm986z1wj06krlrw5ms/T/nix-build-libsepol-2.4.drv-0/libsepol-2.4/src'
clang -Werror -Wall -W -Wundef -Wshadow -Wmissing-format-attribute -O2 -I. -I../include -D_GNU_SOURCE -I../cil/include -fPIC -c -o handle.o handle.c
clang -Werror -Wall -W -Wundef -Wshadow -Wmissing-format-attribute -O2 -I. -I../include -D_GNU_SOURCE -I../cil/include -fPIC -c -o node_record.o node_record.c
node_record.c:76:31: error: no member named 's6_addr32' in 'struct in6_addr'
                        memcpy(addr_bytes, in_addr.s6_addr32, 16);
                                           ~~~~~~~ ^
/nix/store/73ysb5a9r65nisq23bi37zncww10i536-Libsystem-osx-10.11.6/include/secure/_string.h:65:33: note: expanded from macro 'memcpy'
  __builtin___memcpy_chk (dest, src, len, __darwin_obsz0 (dest))
                                ^
node_record.c:168:17: error: no member named 's6_addr32' in 'struct in6_addr'
                        memcpy(&addr.s6_addr32[0], addr_bytes, 16);
                                ~~~~ ^
/nix/store/73ysb5a9r65nisq23bi37zncww10i536-Libsystem-osx-10.11.6/include/secure/_string.h:65:27: note: expanded from macro 'memcpy'
  __builtin___memcpy_chk (dest, src, len, __darwin_obsz0 (dest))
                          ^
node_record.c:168:17: error: no member named 's6_addr32' in 'struct in6_addr'
                        memcpy(&addr.s6_addr32[0], addr_bytes, 16);
                                ~~~~ ^
/nix/store/73ysb5a9r65nisq23bi37zncww10i536-Libsystem-osx-10.11.6/include/secure/_string.h:65:59: note: expanded from macro 'memcpy'
  __builtin___memcpy_chk (dest, src, len, __darwin_obsz0 (dest))
                                                          ^
/nix/store/73ysb5a9r65nisq23bi37zncww10i536-Libsystem-osx-10.11.6/include/secure/_common.h:38:55: note: expanded from macro '__darwin_obsz0'
#define __darwin_obsz0(object) __builtin_object_size (object, 0)
                                                      ^
3 errors generated.
make[1]: *** [Makefile:61: node_record.o] Error 1
make[1]: Leaving directory '/private/var/folders/my/71d693qj5szdm986z1wj06krlrw5ms/T/nix-build-libsepol-2.4.drv-0/libsepol-2.4/src'
make: *** [Makefile:6: all] Error 2
builder for ‘/nix/store/6k9r52ayvvq9x200jyr60n2f5y6067xq-libsepol-2.4.drv’ failed with exit code 2
error: build of ‘/nix/store/6k9r52ayvvq9x200jyr60n2f5y6067xq-libsepol-2.4.drv’ failed
```

### Steps to reproduce

`nix-env -i libsepol`

## Technical details

* System: OS X 10.11.6
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: 17.03pre95548.8ef3eae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20487
