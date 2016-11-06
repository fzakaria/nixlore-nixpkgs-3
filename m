From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volnoti: init at git-2019-09-26
Date: Sun, 06 Nov 2016 09:32:58 +0000
Message-ID: <20175.c258669612@nixpkgs.nixlore.dev>
In-Reply-To: <20175@nixpkgs.nixlore.dev>
References: <20175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20175#issuecomment-258669612
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need `wrapGAppsHook` because `librsvg` provides a gdk-pixbuf module for reading SVGs but gdk-pixbuf needs the svg module path to load it.

Works for me with this patch:

```
diff --git a/pkgs/applications/misc/volnoti/default.nix b/pkgs/applications/misc/volnoti/default.nix
index 869aea1..39dee90 100644
--- a/pkgs/applications/misc/volnoti/default.nix
+++ b/pkgs/applications/misc/volnoti/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub
-, pkgconfig, dbus, gdk_pixbuf, glib, libX11, gtk2
-, dbus_glib, autoreconfHook }:
+, pkgconfig, dbus, gdk_pixbuf, glib, libX11, gtk2, librsvg
+, dbus_glib, autoreconfHook, wrapGAppsHook }:

 stdenv.mkDerivation rec {
   name = "volnoti-${version}";
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
    ./prepare.sh
   '';

-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig autoreconfHook wrapGAppsHook ];

   buildInputs = [
-    pkgconfig dbus gdk_pixbuf glib libX11 gtk2 dbus_glib autoreconfHook
+    dbus gdk_pixbuf glib libX11 gtk2 dbus_glib librsvg
   ];

   meta = with stdenv.lib; {
```
