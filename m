From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glade: format with nixpkgs-fmt
Date: Thu, 07 May 2020 16:53:39 +0000
Message-ID: <87202.patch.fe7e564467ac@nixpkgs.nixlore.dev>
In-Reply-To: <87202@nixpkgs.nixlore.dev>
References: <87202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87202/commits/fe7e564467acbc1e8b3009fab41c62c4de9f8a04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also switch away from dependency aliases and reorder the attributes a bit
---
 pkgs/development/tools/glade/default.nix | 50 ++++++++++++++++++------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/glade/default.nix b/pkgs/development/tools/glade/default.nix
index 504f781f1681..13b3d8c23620 100644
--- a/pkgs/development/tools/glade/default.nix
+++ b/pkgs/development/tools/glade/default.nix
@@ -1,7 +1,20 @@
-{ stdenv, intltool, fetchurl, python3
-, pkgconfig, gtk3, glib, gobject-introspection
-, wrapGAppsHook, itstool, libxml2, docbook_xsl
-, gnome3, gdk-pixbuf, libxslt, gsettings-desktop-schemas }:
+{ stdenv
+, intltool
+, fetchurl
+, python3
+, pkg-config
+, gtk3
+, glib
+, gobject-introspection
+, wrapGAppsHook
+, itstool
+, libxml2
+, docbook-xsl-nons
+, gnome3
+, gdk-pixbuf
+, libxslt
+, gsettings-desktop-schemas
+}:
 
 stdenv.mkDerivation rec {
   pname = "glade";
@@ -12,21 +25,36 @@ stdenv.mkDerivation rec {
     sha256 = "08bayb1rrpblxf6jhhbw2n3c425w170is4l94pampldl4kmsdvzd";
   };
 
-  passthru = {
-    updateScript = gnome3.updateScript { packageName = "glade"; };
-  };
-
   nativeBuildInputs = [
-    pkgconfig intltool itstool wrapGAppsHook docbook_xsl libxslt libxml2 gobject-introspection
+    pkg-config
+    intltool
+    itstool
+    wrapGAppsHook
+    docbook-xsl-nons
+    libxslt
+    libxml2
+    gobject-introspection
   ];
+
   buildInputs = [
-    gtk3 glib libxml2 python3 python3.pkgs.pygobject3
+    gtk3
+    glib
+    libxml2
+    python3
+    python3.pkgs.pygobject3
     gsettings-desktop-schemas
-    gdk-pixbuf gnome3.adwaita-icon-theme
+    gdk-pixbuf
+    gnome3.adwaita-icon-theme
   ];
 
   enableParallelBuilding = true;
 
+  passthru = {
+    updateScript = gnome3.updateScript {
+      packageName = pname;
+    };
+  };
+
   meta = with stdenv.lib; {
     homepage = "https://wiki.gnome.org/Apps/Glade";
     description = "User interface designer for GTK applications";
