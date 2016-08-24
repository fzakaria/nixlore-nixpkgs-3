From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <p@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yelp: adding groff to build inputs for man pages
Date: Wed, 24 Aug 2016 07:01:51 +0000
Message-ID: <17950.patch.93d8c3dea519@nixpkgs.nixlore.dev>
In-Reply-To: <17950@nixpkgs.nixlore.dev>
References: <17950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17950/commits/93d8c3dea5199bb1a1fc094489fab0875e6ccfb7
X-GitHub-Login: myguidingstar-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/core/yelp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/core/yelp/default.nix b/pkgs/desktops/gnome-3/3.20/core/yelp/default.nix
index 13464137bd8b..4ee79bbc3dc5 100644
--- a/pkgs/desktops/gnome-3/3.20/core/yelp/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/yelp/default.nix
@@ -1,5 +1,5 @@
 { stdenv, intltool, fetchurl, webkitgtk, pkgconfig, gtk3, glib
-, file, librsvg, gnome3, gdk_pixbuf, sqlite
+, file, librsvg, gnome3, gdk_pixbuf, sqlite, groff
 , bash, makeWrapper, itstool, libxml2, libxslt, icu, gst_all_1
 , wrapGAppsHook }:
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pkgconfig gtk3 glib webkitgtk intltool itstool sqlite
                   libxml2 libxslt icu file makeWrapper gnome3.yelp_xsl
-                  librsvg gdk_pixbuf gnome3.defaultIconTheme
+                  librsvg gdk_pixbuf gnome3.defaultIconTheme groff
                   gnome3.gsettings_desktop_schemas wrapGAppsHook
                   gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good ];
 
