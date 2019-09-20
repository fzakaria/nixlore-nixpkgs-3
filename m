From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libcanberra-gtk{2,3} on Darwin
Date: Fri, 20 Sep 2019 19:34:36 +0000
Message-ID: <69111.c533682943@nixpkgs.nixlore.dev>
In-Reply-To: <69111@nixpkgs.nixlore.dev>
References: <69111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69111#issuecomment-533682943
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is better, but the libraries still don't build.
```
#include <gdk/gdkx.h>
         ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:1326: libcanberra_gtk3_module_la-canberra-gtk-module.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-1/libcanberra-0.30/src'
make[1]: *** [Makefile:546: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-1/libcanberra-0.30'
make: *** [Makefile:408: all] Error 2
builder for '/nix/store/m9zc6warkdhjnhc7pfs80c3nsscim2dj-libcanberra-0.30.drv' failed with exit code 2
error: build of '/nix/store/m9zc6warkdhjnhc7pfs80c3nsscim2dj-libcanberra-0.30.drv' failed
```
