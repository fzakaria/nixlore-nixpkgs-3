From: "mbucc" <mbucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot build inkscape on osx
Date: Sat, 28 May 2016 04:33:10 +0000
Message-ID: <15768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15768
X-GitHub-Login: mbucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-env -i inkscape-0.91 failed on osx 10.9.5
### Steps to reproduce
```
$ nix-env -i inkscape-0.91
...
In file included from context_surface_quartz.cc:21:
In file included from ../cairomm/quartz_surface.h:25:
/nix/store/v0l98kv189gk6c6d714rm0zc1gxgfhrm-cairo-1.14.6-dev/include/cairo/cairo-quartz.h:43:10: fatal error: 'ApplicationServices/ApplicationServices.h' file not found
#include <ApplicationServices/ApplicationServices.h>
         ^
1 error generated.
Makefile:561: recipe for target 'context_surface_quartz.lo' failed
make[2]: *** [context_surface_quartz.lo] Error 1
make[2]: Leaving directory '/private/var/folders/cy/4988f14n4r35fp39wrt1pfq80000gn/T/nix-build-cairomm-1.12.0.drv-0/cairomm-1.12.0/cairomm'
Makefile:622: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/cy/4988f14n4r35fp39wrt1pfq80000gn/T/nix-build-cairomm-1.12.0.drv-0/cairomm-1.12.0'
Makefile:472: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/qc7v83m39siikalwwhip8z8s0yca6r2w-cairomm-1.12.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/w23jjgbqa3f5nnik8m8322v5r575828y-gtkmm-2.24.4.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/gvcg3brsj9zxda6fjwnvdxzxjdaqjlrm-python-2.7.11-bootstrapped-pip-8.1.2’
killing process 71136
cannot build derivation ‘/nix/store/5zb2z0hgy71jvybbvadqx5rqcj4jbg17-inkscape-0.91.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5zb2z0hgy71jvybbvadqx5rqcj4jbg17-inkscape-0.91.drv’ failed
$
```
## Technical details
- System: Darwin Kernel Version 13.4.0: Mon Jan 11 18:17:34 PST 2016; root:xnu-2422.115.15~1/RELEASE_X86_64 x86_64
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15768
