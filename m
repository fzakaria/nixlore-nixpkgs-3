From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Sun, 23 Apr 2017 12:42:15 +0000
Message-ID: <25133.c296440654@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-296440654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the autotools configure script the following libraries were requested:

-  libXdmcp, epoxy, udev, pcre, libpthreadstubs

These are mostley transitive dependencies from other pkgconfig files like glib or xcb.

```diff
diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 5c1ea345d9..4fc6856e32 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, libsoup, graphicsmagick, json_glib
-, atk, cairo, cmake, curl, dbus_glib, exiv2, glib
+, atk, cairo, cmake, curl, dbus_glib, exiv2, glib, pcre, libpthreadstubs
 , gtk3, ilmbase, intltool, lcms2
 , lensfun, libX11, libexif, libgphoto2, libjpeg
 , libpng, librsvg, libtiff, libxcb
 , openexr, osm-gps-map, pixman, pkgconfig, sqlite, bash, libxslt, openjpeg
-, lua5_3, pugixml, colord, colord-gtk, libxshmfence, libxkbcommon
+, lua5_3, pugixml, colord, colord-gtk, libxshmfence, libxkbcommon, xlibs, epoxy, udev
 , at_spi2_core, libwebp, libsecret, wrapGAppsHook, gnome3
 }:

@@ -20,13 +20,13 @@ stdenv.mkDerivation rec {
   };

   buildInputs =
-    [ atk cairo cmake curl dbus_glib exiv2 glib gtk3
-      ilmbase intltool lcms2 lensfun libX11 libexif
+    [ atk cairo cmake curl dbus_glib exiv2 glib gtk3 pcre libpthreadstubs
+      ilmbase intltool lcms2 lensfun libX11 libexif xlibs.libXdmcp
       libgphoto2 libjpeg libpng
       librsvg libtiff libxcb openexr pixman pkgconfig sqlite libxslt
       libsoup graphicsmagick json_glib openjpeg lua5_3 pugixml
       colord colord-gtk libxshmfence libxkbcommon at_spi2_core
-      libwebp libsecret wrapGAppsHook gnome3.adwaita-icon-theme
+      libwebp libsecret wrapGAppsHook gnome3.adwaita-icon-theme epoxy udev
       osm-gps-map
     ];
```
