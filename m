From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Thu, 20 Jun 2019 19:12:09 +0000
Message-ID: <63113.c504147577@nixpkgs.nixlore.dev>
In-Reply-To: <63113@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#issuecomment-504147577
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>mesa_noglu is also used in other derivations.
>No, it is not

Just using grep gives plenty of hits (that why I am a bit surprised it caused a problem here):
 ```
pkgs/applications/graphics/fbida/default.nix:, epoxy, poppler, mesa_noglu, lirc }:
pkgs/applications/graphics/fbida/default.nix:    mesa_noglu
pkgs/applications/misc/lutris/default.nix:    fluidsynth hidapi mesa_noglu libdrm
pkgs/applications/video/vdr/xineliboutput/default.nix:, xineLib, libjpeg, libextractor, mesa_noglu, libGLU
pkgs/applications/video/vdr/xineliboutput/default.nix:      mesa_noglu
pkgs/applications/virtualization/qemu/default.nix:, openGLSupport ? sdlSupport, mesa_noglu, epoxy, libdrm
pkgs/applications/virtualization/qemu/default.nix:    ++ optionals openGLSupport [ mesa_noglu epoxy libdrm ]
pkgs/applications/window-managers/weston/default.nix:{ stdenv, fetchurl, meson, ninja, pkgconfig, wayland, libGL, mesa_noglu, libxkbcommon, cairo, libxcb
pkgs/applications/window-managers/weston/default.nix:    wayland libGL mesa_noglu libxkbcommon cairo libxcb libXcursor xlibsWrapper udev libdrm
pkgs/build-support/appimage/default.nix:      mesa_noglu
pkgs/desktops/enlightenment/enlightenment.nix:  luajit, bzip2, libpthreadstubs, gdbm, libcap, mesa_noglu,
pkgs/desktops/enlightenment/enlightenment.nix:    mesa_noglu
pkgs/desktops/enlightenment/ephoto.nix:{ stdenv, fetchurl, pkgconfig, efl, pcre, mesa_noglu, makeWrapper }:
pkgs/desktops/enlightenment/ephoto.nix:    mesa_noglu.dev # otherwise pkg-config does not find gbm
pkgs/desktops/enlightenment/rage.nix:{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, gst_all_1, pcre, mesa_noglu, wrapGAppsHook }:
pkgs/desktops/enlightenment/rage.nix:    mesa_noglu.dev
pkgs/desktops/enlightenment/efl.nix:, curl, libinput, systemd, mesa_noglu, writeText, gtk3
pkgs/desktops/enlightenment/efl.nix:  buildInputs = [ openssl zlib lz4 freetype fontconfig SDL libGL mesa_noglu
pkgs/desktops/enlightenment/terminology.nix:{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, pcre, mesa_noglu, makeWrapper }:
pkgs/desktops/enlightenment/terminology.nix:    mesa_noglu
pkgs/development/compilers/halide/default.nix:, libpng, libjpeg, mesa_noglu, eigen, openblas
pkgs/development/compilers/halide/default.nix:  buildInputs = [ llvmPackages.llvm libpng libjpeg mesa_noglu eigen openblas ];
pkgs/development/libraries/cogl/default.nix:, mesa_noglu
pkgs/development/libraries/cogl/default.nix:      glib gdk_pixbuf gobject-introspection wayland mesa_noglu
pkgs/development/libraries/gtk+/3.x.nix:, waylandSupport ? stdenv.isLinux, mesa_noglu, wayland, wayland-protocols
pkgs/development/libraries/gtk+/3.x.nix:    ++ optionals waylandSupport [ mesa_noglu wayland wayland-protocols ]
pkgs/development/libraries/soil/default.nix:{ stdenv, fetchurl, unzip, mesa_noglu, libX11 }:
pkgs/development/libraries/soil/default.nix:  buildInputs = [ unzip mesa_noglu libX11 ];
pkgs/development/libraries/virglrenderer/default.nix:{ stdenv, fetchurl, pkgconfig, libGLU, epoxy, libX11, libdrm, mesa_noglu }:
pkgs/development/libraries/virglrenderer/default.nix:  buildInputs = [ libGLU epoxy libX11 libdrm mesa_noglu ];
pkgs/development/libraries/wlc/default.nix:, libX11, dbus, wayland-protocols, libdrm, mesa_noglu
pkgs/development/libraries/wlc/default.nix:    libpthreadstubs libXdmcp libXext libdrm mesa_noglu ]
pkgs/development/libraries/wlroots/default.nix:, xcbutilwm, libX11, libcap, xcbutilimage, xcbutilerrors, mesa_noglu
pkgs/development/libraries/wlroots/default.nix:    xcbutilwm libX11 libcap xcbutilimage xcbutilerrors mesa_noglu
pkgs/games/steam/chrootenv.nix:    mesa_noglu
pkgs/games/tdm/default.nix:{ stdenv, fetchurl, binutils-unwrapped, scons, gnum4, p7zip, glibc_multi, mesa_noglu
pkgs/games/tdm/default.nix:    glibc_multi mesa_noglu.dev xorg.libX11.dev openal
pkgs/misc/emulators/wine/base.nix:  ++ lib.optionals openglSupport [ pkgs.libGLU_combined pkgs.mesa_noglu.osmesa pkgs.libdrm ]
pkgs/os-specific/linux/kmscube/default.nix:{ stdenv, fetchgit, autoreconfHook, libdrm, libX11, libGL, mesa_noglu, pkgconfig }:
pkgs/os-specific/linux/kmscube/default.nix:  buildInputs = [ libdrm libX11 libGL mesa_noglu ];
pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl:$pcMap{"gbm"} = "mesa_noglu";
pkgs/servers/x11/xorg/default.nix:  xf86videoamdgpu = callPackage ({ stdenv, pkgconfig, fetchurl, xorgproto, mesa_noglu, libGL, libdrm, udev, xorgserver }: stdenv.mkDerivation {
pkgs/servers/x11/xorg/default.nix:    buildInputs = [ xorgproto mesa_noglu libGL libdrm udev xorgserver ];
pkgs/servers/x11/xorg/default.nix:  xf86videoati = callPackage ({ stdenv, pkgconfig, fetchurl, xorgproto, mesa_noglu, libGL, libdrm, udev, libpciaccess, xorgserver }: stdenv.mkDerivation {
pkgs/servers/x11/xorg/default.nix:    buildInputs = [ xorgproto mesa_noglu libGL libdrm udev libpciaccess xorgserver ];
pkgs/servers/x11/xorg/overrides.nix:  mesa_noglu, udev, bootstrap_cmds, bison, flex, clangStdenv, autoreconfHook,
pkgs/servers/x11/xorg/overrides.nix:    buildInputs =  attrs.buildInputs ++ [ mesa_noglu llvm_6 ]; # for libxatracker
pkgs/servers/x11/xorg/overrides.nix:        buildInputs = commonBuildInputs ++ [ libdrm mesa_noglu ];
pkgs/tools/X11/primus/lib.nix:, libX11, libGL, mesa_noglu
pkgs/tools/X11/primus/lib.nix:                "PRIMUS_LOAD_GLOBAL=${mesa_noglu}/lib/libglapi.so"
pkgs/tools/graphics/asymptote/default.nix:  , boehmgc, libGLU, libGL, mesa_noglu, ncurses, readline, gsl, libsigsegv
pkgs/tools/graphics/asymptote/default.nix:     [ freeglut libGLU libGL mesa_noglu.osmesa ]
pkgs/tools/graphics/glmark2/default.nix:  python27, wayland, udev, mesa_noglu, wafHook }:
pkgs/tools/graphics/glmark2/default.nix:    libjpeg libpng xorg.libxcb libX11 libGL libdrm python27 wayland udev mesa_noglu
pkgs/top-level/all-packages.nix:          else mesa_noglu.stubs;
pkgs/top-level/all-packages.nix:  mesa_noglu = callPackage ../development/libraries/mesa {
pkgs/top-level/all-packages.nix:  mesa = mesa_noglu;
pkgs/top-level/all-packages.nix:  mesa_drivers = mesa_noglu.drivers;
```
