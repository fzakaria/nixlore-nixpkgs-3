From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsmbios: 2.3.2 -> 2.3.3
Date: Sat, 11 Nov 2017 21:41:53 +0000
Message-ID: <31538.c343696120@nixpkgs.nixlore.dev>
In-Reply-To: <31538@nixpkgs.nixlore.dev>
References: <31538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31538#issuecomment-343696120
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yet fwupd fails to build ...

```bash
gcc  -Iplugins/altos/fu_plugin_altos@sha -Iplugins/altos -I../plugins/altos -Iplugins/altos/../.. -I../plugins/altos/../.. -Iplugins/altos/../../src -I../plugins/altos/../../src -Iplugins/altos/../../libfwupd -I../plugins/altos/../../libfwupd -I/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0 -I/nix/store/0cgwsihhxi6vzix5vdchrvj8m4qzb3r1-glib-2.54.1/lib/glib-2.0/include -I/nix/store/ddiqh7r6h05bvngkc0ipmxz8220xx20i-appstream-glib-0.7.2/include/libappstream-glib -I/nix/store/7jsm7709nb6gbb6s5wh46jz103z4cnm1-gdk-pixbuf-2.36.7-dev/include/gdk-pixbuf-2.0 -I/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/gio-unix-2.0/ -I/nix/store/bm7rlhzj5vp2xp325mzb47s245bhpl08-gusb-0.2.11/include/gusb-1 -I/nix/store/3fi0ilcv79x5rwcvkysrpmaq3kgdi2dz-libusb-1.0.20-dev/include/libusb-1.0 -I/nix/store/g6byy7fx967kl6fvrlkas4j674fdjch0-libsoup-2.60.0-dev/include/libsoup-2.4 -I/nix/store/cm1m2xvpspcvm581rkb5i8jwqdnp5bb8-libarchive-3.3.2-dev/include -I/nix/store/2f6zmcl2m9jn2a077xhll8n6d1sp49fr-util-linux-2.31-dev/include/uuid -I/nix/store/3j98v4gm0alajr278580wi81ql0j3v7n-gcab-0.7/include/libgcab-1.0 -I/nix/store/z6y20w0ly27n6py23nz6j1nm4n3bbp29-libgudev-232/include/gudev-1.0 -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -O3 -fstack-protector-strong -Waggregate-return -Wunused -Warray-bounds -Wcast-align -Wclobbered -Wdeclaration-after-statement -Wempty-body -Wformat=2 -Wformat-nonliteral -Wformat-security -Wformat-signedness -Wignored-qualifiers -Wimplicit-function-declaration -Winit-self -Wmissing-declarations -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wmissing-parameter-type -Wmissing-prototypes -Wnested-externs -Wno-discarded-qualifiers -Wno-missing-field-initializers -Wno-strict-aliasing -Wno-suggest-attribute=format -Wno-unused-parameter -Wold-style-definition -Woverride-init -Wpointer-arith -Wredundant-decls -Wreturn-type -Wshadow -Wsign-compare -Wstrict-aliasing -Wstrict-prototypes -Wswitch-default -Wtype-limits -Wundef -Wuninitialized -Wunused-but-set-variable -Wwrite-strings -fPIC -pthread '-DG_LOG_DOMAIN="FuPluginAltos"' -MMD -MQ 'plugins/altos/fu_plugin_altos@sha/fu-device-altos.c.o' -MF 'plugins/altos/fu_plugin_altos@sha/fu-device-altos.c.o.d' -o 'plugins/altos/fu_plugin_altos@sha/fu-device-altos.c.o' -c ../plugins/altos/fu-device-altos.c
In file included from /nix/store/0cgwsihhxi6vzix5vdchrvj8m4qzb3r1-glib-2.54.1/lib/glib-2.0/include/glibconfig.h:9:0,
                 from /nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/gtypes.h:32,
                 from /nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib.h:30,
                 from /nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/gobject/gbinding.h:28,
                 from /nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/ddiqh7r6h05bvngkc0ipmxz8220xx20i-appstream-glib-0.7.2/include/libappstream-glib/as-app.h:29,
                 from /nix/store/ddiqh7r6h05bvngkc0ipmxz8220xx20i-appstream-glib-0.7.2/include/libappstream-glib/appstream-glib.h:27,
                 from ../plugins/altos/fu-device-altos.c:24:
/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/gmacros.h:430:43: error: redefinition of 'glib_autoptr_cleanup_GUdevClient'
 #define _GLIB_AUTOPTR_FUNC_NAME(TypeName) glib_autoptr_cleanup_##TypeName
                                           ^
/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/gmacros.h:444:22: note: in expansion of macro '_GLIB_AUTOPTR_FUNC_NAME'
   static inline void _GLIB_AUTOPTR_FUNC_NAME(TypeName) (TypeName **_ptr) { if (*_ptr) (func) (*_ptr); }         \
                      ^~~~~~~~~~~~~~~~~~~~~~~
../plugins/altos/fu-device-altos.c:54:1: note: in expansion of macro 'G_DEFINE_AUTOPTR_CLEANUP_FUNC'
 G_DEFINE_AUTOPTR_CLEANUP_FUNC(GUdevClient, g_object_unref)
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/gmacros.h:430:43: note: previous definition of 'glib_autoptr_cleanup_GUdevClient' was here
 #define _GLIB_AUTOPTR_FUNC_NAME(TypeName) glib_autoptr_cleanup_##TypeName
                                           ^
/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev/include/glib-2.0/glib/gmacros.h:444:22: note: in expansion of macro '_GLIB_AUTOPTR_FUNC_NAME'
   static inline void _GLIB_AUTOPTR_FUNC_NAME(TypeName) (TypeName **_ptr) { if (*_ptr) (func) (*_ptr); }         \
                      ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/z6y20w0ly27n6py23nz6j1nm4n3bbp29-libgudev-232/include/gudev-1.0/gudev/gudevclient.h:39:1: note: in expansion of macro 'G_DEFINE_AUTOPTR_CLEANUP_FUNC'
 G_DEFINE_AUTOPTR_CLEANUP_FUNC (GUdevClient, g_object_unref)
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```


I guess this should wait for #30252
