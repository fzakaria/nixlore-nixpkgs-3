From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Wed, 31 Jan 2018 15:40:17 +0000
Message-ID: <34459.c361971196@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-361971196
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia.stable failure
```
  CC [M]  /build/kernel/nvidia/nv-i2c.o
/build/kernel/nvidia/nv.c: In function 'nv_start_rc_timer':
/build/kernel/nvidia/nv.c:3389:5: error: implicit declaration of function 'init_timer' [-Werror=implicit-function-declaration]
     init_timer(&nvl->rc_timer);
     ^~~~~~~~~~
/build/kernel/nvidia/nv.c:3390:28: error: assignment from incompatible pointer type [-Werror=incompatible-pointer-types]
     nvl->rc_timer.function = nvidia_rc_timer;
                            ^
/build/kernel/nvidia/nv.c:3391:18: error: 'struct timer_list' has no member named 'data'
     nvl->rc_timer.data = (unsigned long) nvl;
                  ^
  CC [M]  /build/kernel/nvidia/nv-mempool.o
  CC [M]  /build/kernel/nvidia/nv-mmap.o
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/scripts/Makefile.build:316: /build/kernel/nvidia/nv.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/Makefile:1508: _module_/build/kernel] Error 2
make[2]: Leaving directory '/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/build'
make[1]: *** [Makefile:146: sub-make] Error 2
make[1]: Leaving directory '/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source'
make: *** [Makefile:84: modules] Error 2
builder for '/nix/store/sl6v7lxzwj6m26h2gppvq7saxihrfg59-nvidia-x11-387.34-4.15.drv' failed with exit code 2
error: build of '/nix/store/sl6v7lxzwj6m26h2gppvq7saxihrfg59-nvidia-x11-387.34-4.15.drv' failed
```
