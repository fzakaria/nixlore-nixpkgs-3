From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Fri, 10 Aug 2018 16:18:20 +0000
Message-ID: <44632.c412132527@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-412132527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=04ffd80c-ef3f-440f-847a-bee2098bc3de)

Attempted: putty

Partial log (click to expand)
```
mv -f $depbase.Tpo $depbase.Po
./../unix/gtkcomm.c:41:10: fatal error: 'gdk/gdkx.h' file not found
#include <gdk/gdkx.h>
         ^~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:1517: unix/gtkcomm.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-putty-0.70.drv-0/putty-0.70/unix'
make: *** [Makefile:1095: all] Error 2
builder for '/nix/store/yadkjq4qhgagiivjm0g89dc9x0pxhpxm-putty-0.70.drv' failed with exit code 2
error: build of '/nix/store/yadkjq4qhgagiivjm0g89dc9x0pxhpxm-putty-0.70.drv' failed
```
