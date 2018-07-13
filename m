From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ir.lv2 doesn't build on unstable
Date: Fri, 13 Jul 2018 12:57:22 +0000
Message-ID: <43481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43481
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package ``ir.lv2`` doesn't build on NixOS unstable.

## Technical details

I get the following error:
```
building '/nix/store/d1xbf56ch6zqi84fv4lygs5rh053vflh-ir.lv2-1.2.3.drv'...
unpacking sources
unpacking source archive /nix/store/i5f1vylwvr60m08g8p3llfwr20y15wkh-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash
g++ ir.cc -Wall -I. -I/usr/include `pkg-config --cflags gtk+-2.0` `pkg-config --cflags gthread-2.0` -D__STDC_FORMAT_MACROS -O2 -ffast-math -D_HAVE_GTK_ATLEAST_2_20 -c -fPIC -o ir.o
ir.cc:37:2: error: #error "This version of IR requires zita-convolver 3.x.x"
 #error "This version of IR requires zita-convolver 3.x.x"
  ^~~~~
ir.cc: In function 'void init_conv(IR*)':
ir.cc:516:9: error: 'class Convproc' has no member named 'set_density'
   conv->set_density(1);
         ^~~~~~~~~~~
ir.cc:524:24: error: no matching function for call to 'Convproc::configure(int, int, uint32_t&, uint32_t&, uint32_t&, Convproc::<unnamed enum>)'
       Convproc::MAXPART);
                        ^
In file included from ir.cc:30:0:
/nix/store/v26bcy25jxh3g70wjcaryz7642ydrn64-zita-convolver-4.0.0/include/zita-convolver.h:387:9: note: candidate: int Convproc::configure(uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, float)
     int configure (uint32_t  ninp,
         ^~~~~~~~~
/nix/store/v26bcy25jxh3g70wjcaryz7642ydrn64-zita-convolver-4.0.0/include/zita-convolver.h:387:9: note:   candidate expects 7 arguments, 6 provided
ir.cc: In function 'void* instantiateIR(const LV2_Descriptor*, double, const char*, const LV2_Feature* const*)':
ir.cc:642:84: warning: 'GThread* g_thread_create(GThreadFunc, gpointer, gboolean, GError**)' is deprecated: Use 'g_thread_new' instead [-Wdeprecated-declarations]
  ir->conf_thread = g_thread_create(IR_configurator_thread, (gpointer)ir, TRUE, NULL);
                                                                                    ^
In file included from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/glib.h:108:0,
                 from ir.cc:26:
/nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/glib/deprecated/gthread.h:104:10: note: declared here
 GThread *g_thread_create       (GThreadFunc       func,
          ^~~~~~~~~~~~~~~
ir.cc: In function 'void init()':
ir.cc:779:14: warning: 'void g_type_init()' is deprecated [-Wdeprecated-declarations]
  g_type_init();
              ^
In file included from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gobject/gobject.h:24:0,
                 from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/396jmkdnpz8f3y49baj1ynmjavm7vysw-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/396jmkdnpz8f3y49baj1ynmjavm7vysw-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdk.h:32,
                 from /nix/store/396jmkdnpz8f3y49baj1ynmjavm7vysw-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:32,
                 from ir.cc:27:
/nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/gobject/gtype.h:686:23: note: declared here
 void                  g_type_init                    (void);
                       ^~~~~~~~~~~
ir.cc:782:21: warning: 'void g_thread_init(gpointer)' is deprecated [-Wdeprecated-declarations]
   g_thread_init(NULL);
                     ^
In file included from /nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/glib.h:108:0,
                 from ir.cc:26:
/nix/store/9j9hb2d04qp5imni57pwfxssljw3kgz0-glib-2.56.0-dev/include/glib-2.0/glib/deprecated/gthread.h:265:10: note: declared here
 void     g_thread_init                   (gpointer vtable);
          ^~~~~~~~~~~~~
make: *** [Makefile:30: ir.o] Error 1
builder for '/nix/store/d1xbf56ch6zqi84fv4lygs5rh053vflh-ir.lv2-1.2.3.drv' failed with exit code 2

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.5, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(bart): `""`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43481
