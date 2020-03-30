From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: make x11 optional, disabled on darwin
Date: Mon, 30 Mar 2020 20:28:31 +0000
Message-ID: <57685.c606230762@nixpkgs.nixlore.dev>
In-Reply-To: <57685@nixpkgs.nixlore.dev>
References: <57685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57685#issuecomment-606230762
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks building Cairo for me on MacOS with the following message:
```
In file included from cairo-xlib-display.c:40:
In file included from ./cairo-xlib-private.h:40:
./cairo-xlib-xrender-private.h:39:10: fatal error: 'X11/Xlib.h' file not found
#include <X11/Xlib.h>
         ^~~~~~~~~~~~
1 error generated.
make[3]: *** [Makefile:2358: cairo-xlib-display.lo] Error 1
make[3]: Leaving directory '/private/var/folders/tp/9fpldz0s6j93ln6_dd6pwhsm0000gn/T/nix-build-cairo-1.16.0.drv-0/cairo-1.16.0/src'
make[2]: *** [Makefile:1955: all] Error 2
make[2]: Leaving directory '/private/var/folders/tp/9fpldz0s6j93ln6_dd6pwhsm0000gn/T/nix-build-cairo-1.16.0.drv-0/cairo-1.16.0/src'
make[1]: *** [Makefile:910: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/tp/9fpldz0s6j93ln6_dd6pwhsm0000gn/T/nix-build-cairo-1.16.0.drv-0/cairo-1.16.0'
make: *** [Makefile:761: all] Error 2
```
