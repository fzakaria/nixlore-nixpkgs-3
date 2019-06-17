From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.49.1_=E2=86=92_0.50.1?=
Date: Mon, 17 Jun 2019 20:44:25 +0000
Message-ID: <57767.c502843839@nixpkgs.nixlore.dev>
In-Reply-To: <57767@nixpkgs.nixlore.dev>
References: <57767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57767#issuecomment-502843839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar failure for Sway:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/m5bciwjgsadybzisiad15g54fhikhngg-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/l4g7lb333j3bm1qsfx723ymaqhwy85mi-sway-config-no-nix-store-references.patch
patching file config.in
applying patch /nix/store/sdmqf08f6l6wmqapm0ibys0a0s82hk3h-load-configuration-from-etc.patch
patching file meson.build
patching file sway/config.c
Hunk #1 succeeded at 358 (offset 41 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=release         --libdir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/lib --libexecdir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/libexec         --bindir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/bin --sbindir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/sbin         --includedir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/include         --mandir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/share/man --infodir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/share/info         --localedir=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1/share/locale         -Dauto_features=disabled         --prefix=/nix/store/mlia4vm6mmrymwxwxcdzbq0d9vyqllxf-sway-1.1.1 -Ddefault-wallpaper=false -Dxwayland=enabled -Dgdk-pixbuf=enabled -Dtray=enabled -Dman-pages=enabled 
The Meson build system
Version: 0.51.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Project name: sway
Project version: 1.1.1
C compiler for the build machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
C compiler for the host machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/bvmnh4l0fqccp1f2ym1csf7269mf9bl6-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency json-c found: YES 0.13.1
Run-time dependency libpcre found: YES 8.43
Run-time dependency wayland-server found: YES 1.17.0
Run-time dependency wayland-client found: YES 1.17.0
Run-time dependency wayland-cursor found: YES 1.17.0
Run-time dependency wayland-egl found: YES 18.1.0
Run-time dependency wayland-protocols found: YES 1.17
Run-time dependency xkbcommon found: YES 0.8.0
Run-time dependency cairo found: YES 1.16.0
Run-time dependency pango found: YES 1.43.0
Run-time dependency pangocairo found: YES 1.43.0
Run-time dependency gdk-pixbuf-2.0 found: YES 2.38.1
Run-time dependency pixman-1 found: YES 0.38.4
Run-time dependency libevdev found: YES 1.6.0
Run-time dependency libinput found: YES 1.13.2
Run-time dependency libsystemd found: YES 239
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libelogind found: NO (tried pkgconfig and cmake)
Run-time dependency xcb found: YES 1.13.1
Library m found: YES
Library rt found: YES
Program git found: NO
Subproject directory not found and wlroots.wrap file not found
Subproject  subprojects/wlroots is buildable: NO (disabling)
Run-time dependency wlroots found: YES 0.6.0.0
Fetching value of define "WLR_HAS_XWAYLAND" with dependency wlroots: 1 
Found pkg-config: /nix/store/bvmnh4l0fqccp1f2ym1csf7269mf9bl6-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency scdoc found: NO (tried pkgconfig)

meson.build:98:0: ERROR: Dependency "scdoc" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

It appears that dependencies are sometimes not found in subprojects.
