From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus: fix #16292
Date: Tue, 21 Jun 2016 14:49:53 +0000
Message-ID: <16399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16399
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for bug #16292 

change environmental variable in wrapper
    GDK_PIXBUF_MODULE_FILE -> GDK_PIXBUF_MODULEDIR
https://developer.gnome.org/gdk-pixbuf/unstable/gdk-pixbuf-query-loaders.html

This patch is only for the ibus package. I think however, this substitution should be done for all packages. The given link specifies GDK_PIXBUF_MODULE_FILE as a write to location. So clearly, GDK_PIXBUF_MODULE_FILE can not point to a file in the nix store.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16399
base-commit: 9e2866d5de1d2fb968e475b45c6be01d83f09299
