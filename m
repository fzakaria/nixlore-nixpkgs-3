From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus: $GDK_PIXBUF_MODULE_FILE can only be one file
Date: Fri, 17 Jun 2016 12:42:26 +0000
Message-ID: <16292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16292
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ibus-setup crashes on startup
ibus-daemon crashes on shortcut

```
(ibus-setup:2305): GdkPixbuf-WARNING **: Cannot open pixbuf loader module file '/nix/store/a75mhbbh6j97q5gkqzyr6rbq2d5slhgj-librsvg-2.40.9/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache:/nix/store/a75mhbbh6j97q5gkqzyr6rbq2d5slhgj-librsvg-2.40.9/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache': No such file or directory
```

The problem is this line in the wrapper

```
export GDK_PIXBUF_MODULE_FILE=/nix/store/a75mhbbh6j97q5gkqzyr6rbq2d5slhgj-librsvg-2.40.9/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache${GDK_PIXBUF_MODULE_FILE:+:}$GDK_PIXBUF_MODULE_FILE
```

GDK_PIXBUF_MODULE_FILE can only be one file. Not multiple files. This is because it is meant as a write to location. https://developer.gnome.org/gdk-pixbuf/unstable/gdk-pixbuf-query-loaders.html

I tested it, and it works perfectly if there is only one file. In my current system, the wrapper makes GDK_PIXBUF_MODULE_FILE contain two times the same file anyway.

nixos https://nixos.org/channels/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16292
