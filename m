From: "tlevine" <tlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash: reports are displayed as HTML text rather than being rendered
Date: Mon, 21 Mar 2016 15:27:33 +0000
Message-ID: <14105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14105
X-GitHub-Login: tlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
```
$ uname -a
Linux tlevine 4.1.13 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
$ nixos-version
16.03pre73316.93d8671 (Emu)
$ nix-env --version
nix-env (Nix) 1.10
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03pre73316.93d8671"
```
I will mention building with webkit; this is the patch for that.
```
$ git diff --p
diff --git i/pkgs/applications/office/gnucash/2.6.nix w/pkgs/applicatio[62/197]
e/gnucash/2.6.nix
index 3c2348b..6a0bf11 100644
--- i/pkgs/applications/office/gnucash/2.6.nix
+++ w/pkgs/applications/office/gnucash/2.6.nix
@@ -2,6 +2,7 @@
 , intltool, glib, gtk, libofx, aqbanking, gwenhywfar, libgnomecanvas, goffice
 , webkit, glibcLocales, gsettings_desktop_schemas, makeWrapper, dconf, file
 , gettext, swig, slibGuile, enchant, bzip2, isocodes, libdbi, libdbiDrivers
+, webkitgtk
 }:

 /*
@@ -27,6 +28,8 @@ stdenv.mkDerivation rec {
     glib gtk goffice webkit
     # gnome...
     dconf gconf libgnomecanvas gsettings_desktop_schemas
+    # html reports
+    webkitgtk
     # financial
     libofx aqbanking gwenhywfar
     # perl
```
## Issue

One present issue with the GnuCash package is that HTML reports
are displayed as HTML text rather than being rendered.
## Why it's broken

I read in ./configure --help that the HTML engine is webkit
```
  --with-html-engine=[webkit]
                          Obsolete: Only webkit is used as HTML engine now
```
and saw a corresponding include in the GnuCash source code,
```
#include <webkit/webkit.h>
```
so I tried building with nixos.webkit. Alas, that didn't change anything.
I also didn't see anything when I set the --debug flag.

There's apparently some difficulty in [installing webkit with Nix](https://lists.webkit.org/pipermail/webkit-dev/2014-January/026082.html)
so I guess the issue is that we don't have a good webkit package
and that GnuCash doesn't make it obvious when this is broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14105
