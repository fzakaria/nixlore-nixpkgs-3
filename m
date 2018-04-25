From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libdbusmenu-gtk3-16.04.0 broken
Date: Wed, 25 Apr 2018 17:44:37 +0000
Message-ID: <39495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39495
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Generation succeeded - 0 warning(s)
make[3]: Leaving directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/libdbusmenu-gtk'
make[2]: Leaving directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/libdbusmenu-gtk'
Making all in tools
make[2]: Entering directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/tools'
Making all in testapp
make[3]: Entering directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/tools/testapp'
  CC       dbusmenu_testapp-main.o
main.c:31:10: fatal error: json-glib/json-glib.h: No such file or directory
 #include <json-glib/json-glib.h>
          ^~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [Makefile:507: dbusmenu_testapp-main.o] Error 1
make[3]: Leaving directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/tools/testapp'
make[2]: *** [Makefile:668: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0/tools'
make[1]: *** [Makefile:486: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-libdbusmenu-gtk3-16.04.0.drv-0/libdbusmenu-16.04.0'
make: *** [Makefile:417: all] Error 2
builder for '/nix/store/lq6vsc7z096pzsj43c2j7a2vzwkb3475-libdbusmenu-gtk3-16.04.0.drv' failed with exit code 2
```
Seems to be missing json-glib dependency.

### Steps to reproduce

nix-env -k -iA nixos.remmina

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39495
