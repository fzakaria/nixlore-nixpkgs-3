From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gtk applications error
Date: Sat, 25 Jun 2016 09:39:08 +0000
Message-ID: <16490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16490
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm unable to run any gtk application (e.g. udiskie, libreoffice). It's always the same error:

```
~ ❯ udiskie --tray

** (.udiskie-wrapped:998): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(.udiskie-wrapped:998): GdkPixbuf-WARNING **: Cannot open pixbuf loader module file '/nix/store/7d19s135wzzy7xa9p12kw2y297s29p4q-librsvg-2.40.9-dev/lib/gdk-pixbuf-2.0/*/loaders.cache': No such file or directory

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > /nix/store/7d19s135wzzy7xa9p12kw2y297s29p4q-librsvg-2.40.9-dev/lib/gdk-pixbuf-2.0/*/loaders.cache
to make things work again for the time being.

(.udiskie-wrapped:998): Gtk-WARNING **: Theme parsing error: gtk.css:3749:29: The style property GtkButton:inner-border is deprecated and shouldn't be used anymore. It will be removed in a future version

(.udiskie-wrapped:998): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/icons/16x16/status/image-missing.png.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:gtkiconhelper.c:493:ensure_surface_for_gicon: assertion failed: (destination)
```
## Technical details
- System: 16.09pre85639.453086a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85639.453086a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16490
