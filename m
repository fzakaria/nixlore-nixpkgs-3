From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Wed, 27 Nov 2019 09:46:17 +0000
Message-ID: <70295.c559011710@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#issuecomment-559011710
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build adapta-gtk-theme and somehow egl-wayland was a dependency of it.

Anyhow, it failed to build on my machine with
```
marcus@sevens> nix-build -A egl-wayland                                                            ~/tempbuild/nixpkgs
these derivations will be built:
  /nix/store/iq61rj6j753wx0r9v80ffp6b42rvmpy8-egl-wayland-1.1.4.drv
building '/nix/store/iq61rj6j753wx0r9v80ffp6b42rvmpy8-egl-wayland-1.1.4.drv'...
unpacking sources
unpacking source archive /nix/store/185x4vczf186q98vrxlz3c766d28ycrs-source
source root is source
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/lib --libexecdir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/libexec         --bindir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/bin --sbindir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/sbin         --includedir=/nix/store/94n6a7s5pz637hv31dl22ixbssq6i2a7-egl-wayland-1.1.4-dev/include         --mandir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/share/man --infodir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/share/info         --localedir=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/5qz33mfqj9n6lmd3fbbkccy00xm458sm-egl-wayland-1.1.4
The Meson build system
Version: 0.51.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Project name: wayland-eglstream
Project version: 1.1.4
C compiler for the host machine: /nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/cc (gcc 8.3.0 "gcc (GCC) 8.3.0")
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/dnxp63231krq8l87kyhkbwic3w9s1pd9-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency eglexternalplatform found: YES 1.1
Run-time dependency wayland-server found: YES 1.17.0
Run-time dependency wayland-client found: YES 1.17.0
Run-time dependency wayland-egl-backend found: YES 3
Run-time dependency threads found: YES
Found pkg-config: /nix/store/dnxp63231krq8l87kyhkbwic3w9s1pd9-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Build-time dependency wayland-scanner found: YES 1.17.0
Program /nix/store/h0b47l5z1fqxcgxnh87j4dj72l71zn8h-wayland-1.17.0/bin/wayland-scanner found: YES (/nix/store/h0b47l5z1fqxcgxnh87j4dj72l71zn8h-wayland-1.17.0/bin/wayland-scanner)
Configuring wayland-eglstream.pc using configuration
Configuring wayland-eglstream-protocols.pc using configuration
Checking for function "dlsym" : NO
Library dl found: YES
Compiler for C supports arguments -Wpedantic: YES
Build targets in project: 7
Option buildtype is: plain [default: debugoptimized]
Found ninja-1.9.0 at /nix/store/sdh59gf21q30k2pyjmhq85gnajsiji5d-ninja-1.9.0/bin/ninja
meson: enabled parallel building
building
build flags: -j4 -l4
[6/18] Compiling C object 'src/25a6634@@nvidia-egl-wayland@sha/wayland-egldevice.c.o'.and-eglstream_wayland-eglstream-controller-protocol.c.o'.
FAILED: src/25a6634@@nvidia-egl-wayland@sha/wayland-egldevice.c.o
/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/cc -Isrc/25a6634@@nvidia-egl-wayland@sha -Isrc -I../src -I../include -I../wayland-egl -Iwayland-eglstream -I/nix/store/scp3wbv44ch6mdrjjhf1d3x0qnb41il6-eglexternalplatform-1.1/include -I/nix/store/h0b47l5z1fqxcgxnh87j4dj72l71zn8h-wayland-1.17.0/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -std=gnu99 -Wall -Werror -fvisibility=hidden -DWL_HIDE_DEPRECATED -Wno-pedantic -fPIC -pthread -MD -MQ 'src/25a6634@@nvidia-egl-wayland@sha/wayland-egldevice.c.o' -MF 'src/25a6634@@nvidia-egl-wayland@sha/wayland-egldevice.c.o.d' -o 'src/25a6634@@nvidia-egl-wayland@sha/wayland-egldevice.c.o' -c ../src/wayland-egldevice.c
In file included from ../src/wayland-egldevice.c:23:
../include/wayland-egldevice.h:26:10: fatal error: EGL/egl.h: No such file or directory
 #include <EGL/egl.h>
          ^~~~~~~~~~~
compilation terminated.
[9/18] Compiling C object 'src/25a6634@@nvidia-egl-wayland@sha/wayland-thread.c.o'.ayland-eglstream_wayland-eglstream-controller-protocol.c.o'.
FAILED: src/25a6634@@nvidia-egl-wayland@sha/wayland-thread.c.o
/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/cc -Isrc/25a6634@@nvidia-egl-wayland@sha -Isrc -I../src -I../include -I../wayland-egl -Iwayland-eglstream -I/nix/store/scp3wbv44ch6mdrjjhf1d3x0qnb41il6-eglexternalplatform-1.1/include -I/nix/store/h0b47l5z1fqxcgxnh87j4dj72l71zn8h-wayland-1.17.0/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -std=gnu99 -Wall -Werror -fvisibility=hidden -DWL_HIDE_DEPRECATED -Wno-pedantic -fPIC -pthread -MD -MQ 'src/25a6634@@nvidia-egl-wayland@sha/wayland-thread.c.o' -MF 'src/25a6634@@nvidia-egl-wayland@sha/wayland-thread.c.o.d' -o 'src/25a6634@@nvidia-egl-wayland@sha/wayland-thread.c.o' -c ../src/wayland-thread.c
In file included from ../src/wayland-thread.c:29:
../include/wayland-egldisplay.h:26:10: fatal error: EGL/egl.h: No such file or directory
 #include <EGL/egl.h>
          ^~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.
builder for '/nix/store/iq61rj6j753wx0r9v80ffp6b42rvmpy8-egl-wayland-1.1.4.drv' failed with exit code 1
error: build of '/nix/store/iq61rj6j753wx0r9v80ffp6b42rvmpy8-egl-wayland-1.1.4.drv' failed
```
Are you missing those Khronos EGL headers?

Also, @andersk, I'm using Sway window manager and the firefox-wayland package (on NixOS) and `about:support` says I'm rendering through Wayland.
