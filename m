From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [unstable] gnome3.glade does not build
Date: Sun, 05 Nov 2017 10:57:28 +0000
Message-ID: <31272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31272
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
glade-signal-editor.c:855:3: warning: 'gtk_style_context_get_background_color' is deprecated: Use 'gtk_render_background' instead [-Wdeprecated-declarations]
   gtk_style_context_get_background_color (context, state, &rgba);
   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/18gpnj11bvvg2r6mx1a207yhn5cl7078-gtk+3-3.22.24-dev/include/gtk-3.0/gtk/gtkicontheme.h:27:0,
                 from /nix/store/18gpnj11bvvg2r6mx1a207yhn5cl7078-gtk+3-3.22.24-dev/include/gtk-3.0/gtk/gtk.h:123,
                 from ../gladeui/glade-property-class.h:6,
                 from ../gladeui/glade-widget-adaptor.h:5,
                 from glade.h:25,
                 from glade-signal-editor.c:35:
/nix/store/18gpnj11bvvg2r6mx1a207yhn5cl7078-gtk+3-3.22.24-dev/include/gtk-3.0/gtk/gtkstylecontext.h:1201:6: note: declared here
 void gtk_style_context_get_background_color (GtkStyleContext *context,
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC       libgladeui_2_la-glade-signal-model.lo
glade-signal-model.c:68:1: error: conflicting types for 'g_ptr_array_find'
 g_ptr_array_find (GPtrArray *array, gpointer data)
 ^~~~~~~~~~~~~~~~
In file included from /nix/store/kbh1dk6k8chjh853w5d6sadlkdh94j74-glib-2.54.1-dev/include/glib-2.0/glib.h:31:0,
                 from /nix/store/kbh1dk6k8chjh853w5d6sadlkdh94j74-glib-2.54.1-dev/include/glib-2.0/gobject/gbinding.h:28,
                 from /nix/store/kbh1dk6k8chjh853w5d6sadlkdh94j74-glib-2.54.1-dev/include/glib-2.0/glib-object.h:23,
                 from glade-signal-model.h:23,
                 from glade-signal-model.c:23:
/nix/store/kbh1dk6k8chjh853w5d6sadlkdh94j74-glib-2.54.1-dev/include/glib-2.0/glib/garray.h:186:12: note: previous declaration of 'g_ptr_array_find' was here
 gboolean   g_ptr_array_find               (GPtrArray        *haystack,
            ^~~~~~~~~~~~~~~~
make[3]: *** [Makefile:1210: libgladeui_2_la-glade-signal-model.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-glade-3.20.0.drv-0/glade-3.20.0/gladeui'
make[2]: *** [Makefile:715: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-glade-3.20.0.drv-0/glade-3.20.0/gladeui'
make[1]: *** [Makefile:505: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-glade-3.20.0.drv-0/glade-3.20.0'
make: *** [Makefile:435: all] Error 2
builder for ‘/nix/store/hmxi2jw1qnq12ma382c8yds39qknc8xz-glade-3.20.0.drv’ failed with exit code 2
error: build of ‘/nix/store/hmxi2jw1qnq12ma382c8yds39qknc8xz-glade-3.20.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce

`nix-shell -p gnome3.glade`

## Technical details

* System: 18.03pre118631.66b63d2f5a (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre118631.66b63d2f5a"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31272
