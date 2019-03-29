From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building error with fish and bumblebee
Date: Fri, 29 Mar 2019 13:48:05 +0000
Message-ID: <58240.c478003745@nixpkgs.nixlore.dev>
In-Reply-To: <58240@nixpkgs.nixlore.dev>
References: <58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58240#issuecomment-478003745
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so I can't reproduce this, the failing derivation is `/nix/store/p89bkk0p8hgwg6xfrw4x3pbf2nmw3la2-primus-lib-2015-04-28.drv` as seen from your logs, which is `pkgsi686Linux.primusLib` in 07b42ccf2de451342982b550657636d891c4ba35 (latest nixos-unstable), referenced from https://github.com/NixOS/nixpkgs/blob/07b42ccf2de451342982b550657636d891c4ba35/pkgs/top-level/all-packages.nix#L20008-L20013 Building this myself (I'm on x86_64 too) works without problems:
```
$ nix-build -A pkgsi686Linux.primusLib --check                       remotes/channels/nixos-unstable ✭ ◼
checking outputs of '/nix/store/p89bkk0p8hgwg6xfrw4x3pbf2nmw3la2-primus-lib-2015-04-28.drv'...
unpacking sources
unpacking source archive /nix/store/w9269dhydjdl6q3clzs19pjkxp0a9xhr-source
source root is source
patching sources
applying patch /nix/store/wi0rn8p88nrd00g6pvvm2kh0k319rlvd-2f429e232581c556df4f4bf210aee8a0c99c60b7.patch
patching file libglfork.cpp
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/vqq275dnd5lbjfdxffa8864w4mxrinx2-bash-4.4-p23/bin/bash LIBDIR=\$\(out\)/lib PRIMUS_libGLa=/nix/store/bxjgqcz24cjmw7jarc7w0fp9inn7g86c-libglvnd-1.0.0/lib/libGL.so PRIMUS_libGLd=/nix/store/3dllgjhps0q8w44z3vrlwr8qh4wh8q23-libGL-1.0.0/lib/libGL.so PRIMUS_LOAD_GLOBAL=/nix/store/9a8wml7sg26y3h7wvsyl64yr6srdn484-mesa-noglu-18.3.4/lib/libglapi.so
mkdir -p /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28/lib
g++  -Wall -g -Werror=missing-declarations -Werror=attributes -DBUMBLEBEE_SOCKET='"/var/run/bumblebee.socket"' -DPRIMUS_SYNC='"0"' -DPRIMUS_VERBOSE='"1"' -DPRIMUS_UPLOAD='"0"' -DPRIMUS_SLEEP='"90"' -DPRIMUS_DISPLAY='":8"' -DPRIMUS_LOAD_GLOBAL='"/nix/store/9a8wml7sg26y3h7wvsyl64yr6srdn484-mesa-noglu-18.3.4/lib/libglapi.so"' -DPRIMUS_libGLa='"/nix/store/bxjgqcz24cjmw7jarc7w0fp9inn7g86c-libglvnd-1.0.0/lib/libGL.so"' -DPRIMUS_libGLd='"/nix/store/3dllgjhps0q8w44z3vrlwr8qh4wh8q23-libGL-1.0.0/lib/libGL.so"' -fvisibility=hidden -fPIC -shared -Wl,-Bsymbolic -o /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28/lib/libGL.so.1 libglfork.cpp -lX11 -lpthread -lrt
libglfork.cpp:1024:2: warning: #warning Enabled workarounds for applications demanding more than promised by the OpenGL ABI [-Wcpp]
 #warning Enabled workarounds for applications demanding more than promised by the OpenGL ABI
  ^~~~~~~
libglfork.cpp: In function 'void* readback_work(void*)':
libglfork.cpp:551:29: warning: 'height' may be used uninitialized in this function [-Wmaybe-uninitialized]
     primus.afns.glReadPixels(0, 0, width, height, GL_BGRA, GL_UNSIGNED_BYTE, NULL);
     ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libglfork.cpp:551:29: warning: 'width' may be used uninitialized in this function [-Wmaybe-uninitialized]
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28
shrinking /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28/lib/libGL.so.1
strip is /nix/store/jnky2ba7kb4rq494g5kgdprhxkrb40l7-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28/lib
patching script interpreter paths in /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28
checking for references to /build/ in /nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28...
/nix/store/ya554yqwkx1wxkhbrg271wpcnpnsvf46-primus-lib-2015-04-28
```
Pinging @abbradar as the main author of the bumblebee and primus stuff
