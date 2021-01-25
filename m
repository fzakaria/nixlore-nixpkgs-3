From: "freckletonj" <freckletonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Mon, 25 Jan 2021 18:24:38 +0000
Message-ID: <39493.c767018363@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-767018363
X-GitHub-Login: freckletonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this is still an issue. Emacs frequently crashes, eg when hovering a link in markdown, with the `stderr`:

```sh
(emacs:16021): GLib-GIO-CRITICAL **: 10:18:40.025: g_settings_schema_source_lookup: assertion 'source != NULL' failed

(emacs:16021): Gtk-WARNING **: 10:18:51.057: Could not load a pixbuf from /org/gtk/libgtk/icons/16x16/status/image-missing.png.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Fatal error 6: Aborted
```

and a line in `~/.xsession-errors` of `user error (Error in function getWindowAttributes)`.
