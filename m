From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Fri, 11 Oct 2019 20:26:11 +0000
Message-ID: <70983.c541212052@nixpkgs.nixlore.dev>
In-Reply-To: <70983@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#issuecomment-541212052
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, the errors are all like this:

```
> Task :graphics:linkLinuxGlassGlass
In file included from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkobject.h:37,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkwidget.h:36,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkcontainer.h:35,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkbin.h:35,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkwindow.h:36,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkdialog.h:35,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:33,
                 from /build/rt-13+14/modules/javafx.graphics/src/main/native-glass/gtk/wrapped.c:36:
/nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1: error: 'GTypeDebugFlags' is deprecated [-Werror=deprecated-declarations]
 void            gtk_type_init   (GTypeDebugFlags    debug_flags);
 ^~~~
In file included from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gobject/gobject.h:24,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdk.h:32,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:32,
                 from /build/rt-13+14/modules/javafx.graphics/src/main/native-glass/gtk/wrapped.c:36:
/nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gobject/gtype.h:679:1: note: declared here
 {
 ^
In file included from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtktoolitem.h:31,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:126,
                 from /build/rt-13+14/modules/javafx.graphics/src/main/native-glass/gtk/wrapped.c:36:
/nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3: error: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Werror=deprecated-declarations]
   GTimeVal last_popdown;
   ^~~~~~~~
In file included from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/glib.h:30,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gobject/gbinding.h:28,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gdk/gdk.h:32,
                 from /nix/store/375635822k7wgr9l49b4rrdwdh6b3h5f-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:32,
                 from /build/rt-13+14/modules/javafx.graphics/src/main/native-glass/gtk/wrapped.c:36:
/nix/store/sqvbi2ypbnldgxl7fsx0jzcsvl8y0047-glib-2.62.0-dev/include/glib-2.0/glib/gtypes.h:551:8: note: declared here
 struct _GTimeVal
        ^~~~~~~~~
cc1: all warnings being treated as errors
```

I think there was a massive GTK update that landed recently, probably that's the cause ...
