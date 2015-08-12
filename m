From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 13:58:57 +0000
Message-ID: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to change to the unstable channel. Seeing that it have changed to the nvidia 352-ish drive I tried to activate the nvidiaLegacy340:

```
services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
```

But It was unable to build it. Having litte to none knowledge about the nvidia drivers it might a problem here. nixos-rebuild is yeilding these errors:

```
test -e include/generated/autoconf.h -a -e include/config/auto.conf || (        \
echo >&2;                           \
echo >&2 "  ERROR: Kernel configuration is invalid.";       \
echo >&2 "         include/generated/autoconf.h or include/config/auto.conf are missing.";\
echo >&2 "         Run 'make oldconfig && make prepare' on kernel src to fix it.";  \
echo >&2 ;                          \
false)
```

and

```
/tmp/nix-build-nvidia-x11-340.76-3.18.19.drv-0/kernel/nv-pat.c: In function 'nv_disable_caches':
/tmp/nix-build-nvidia-x11-340.76-3.18.19.drv-0/kernel/nv-pat.c:39:5: error: implicit declaration of function 'read_cr4' [-Werror=implicit-function-declaration]
     *cr4 = read_cr4();
     ^
/tmp/nix-build-nvidia-x11-340.76-3.18.19.drv-0/kernel/nv-pat.c:40:5: error: implicit declaration of function 'write_cr4' [-Werror=implicit-function-declaration]
     if (*cr4 & 0x80) write_cr4(*cr4 & ~0x80);
     ^
cc1: some warnings being treated as errors
```

and 

```
NVIDIA: left KBUILD.
nvidia.ko failed to build!
Makefile:181: recipe for target 'nvidia.ko' failed
make: *** [nvidia.ko] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9218
