From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcowsay: Init at 1.5
Date: Sat, 01 Feb 2020 20:39:18 +0000
Message-ID: <79024.c581067221@nixpkgs.nixlore.dev>
In-Reply-To: <79024@nixpkgs.nixlore.dev>
References: <79024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79024#issuecomment-581067221
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm seems like this doesn't work:
```
In file included from display_cow.c:37:
floating_shape.h:30:4: error: unknown type name 'GdkDrawable'
   30 |    GdkDrawable *mask_bitmap;
      |    ^~~~~~~~~~~
display_cow.c: In function 'display_cow':
display_cow.c:244:4: warning: 'gdk_screen_get_n_monitors' is deprecated: Use 'gdk_display_get_n_monitors' instead [-Wdeprecated-declarations]
  244 |    gint n_monitors = gdk_screen_get_n_monitors(screen);
      |    ^~~~
In file included from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from display_cow.c:29:
/nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdkscreen.h:74:14: note: declared here
   74 | gint         gdk_screen_get_n_monitors        (GdkScreen    *screen);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~
display_cow.c:251:4: warning: 'gdk_screen_get_monitor_geometry' is deprecated: Use 'gdk_monitor_get_geometry' instead [-Wdeprecated-declarations]
  251 |    gdk_screen_get_monitor_geometry(screen, pick, &geom);
      |    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from display_cow.c:29:
/nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdkscreen.h:78:14: note: declared here
   78 | void         gdk_screen_get_monitor_geometry  (GdkScreen    *screen,
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
display_cow.c: In function 'try_dbus':
display_cow.c:359:4: warning: 'g_type_init' is deprecated [-Wdeprecated-declarations]
  359 |    g_type_init();
      |    ^~~~~~~~~~~
In file included from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gobject/gobject.h:24,
                 from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/79k23ba41sqbr95x32zyb0w0k3smkkwk-gtk+3-3.24.12-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from display_cow.c:29:
/nix/store/20jfnqdap9kni2gir3lxb12m4mhrfkx6-glib-2.62.4-dev/include/glib-2.0/gobject/gtype.h:691:23: note: declared here
  691 | void                  g_type_init                    (void);
      |                       ^~~~~~~~~~~
display_cow.c: In function 'load_cow':
display_cow.c:91:7: warning: ignoring return value of 'asprintf', declared with attribute warn_unused_result [-Wunused-result]
   91 |       asprintf(&cow_path, "%s/%s_%s.png", DATADIR,
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   92 |          get_string_option("image_base"),
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   93 |          get_string_option("cow_size"));
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:477: display_cow.o] Error 1
make[2]: Leaving directory '/build/xcowsay-1.4/src'
make[1]: *** [Makefile:494: all-recursive] Error 1
make[1]: Leaving directory '/build/xcowsay-1.4'
make: *** [Makefile:371: all] Error 2
builder for '/nix/store/m1sc2cwwmd4lkp62if9p8cf5a4qq59zf-xcowsay-1.4.drv' failed with exit code 2
```
