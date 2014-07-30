From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added meta information
Date: Wed, 30 Jul 2014 22:58:09 +0000
Message-ID: <3413.patch.6a7d82d00004@nixpkgs.nixlore.dev>
In-Reply-To: <3413@nixpkgs.nixlore.dev>
References: <3413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3413/commits/6a7d82d00004aa75512ab7268504f12c8b4f3124
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gtkpod/default.nix             | 7 ++++---
 pkgs/desktops/gnome-3/3.12/devtools/anjuta/default.nix | 7 +++++++
 pkgs/desktops/gnome-3/3.12/devtools/gdl/default.nix    | 7 +++++++
 pkgs/desktops/gnome-3/3.12/misc/libgda/default.nix     | 7 +++++++
 4 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/gtkpod/default.nix b/pkgs/applications/audio/gtkpod/default.nix
index a13ad2402889..80a7cf52cd8d 100644
--- a/pkgs/applications/audio/gtkpod/default.nix
+++ b/pkgs/applications/audio/gtkpod/default.nix
@@ -33,10 +33,11 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "GTK Manager for an Apple ipod";
     homepage = http://gtkpod.sourceforge.net;
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = with stdenv.lib.platforms; linux;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.skeidel ];
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.12/devtools/anjuta/default.nix b/pkgs/desktops/gnome-3/3.12/devtools/anjuta/default.nix
index c372d5165381..79bfd8952578 100644
--- a/pkgs/desktops/gnome-3/3.12/devtools/anjuta/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/devtools/anjuta/default.nix
@@ -18,4 +18,11 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ pkgconfig flex bison gtk3 libxml2 gnome3.gjs gnome3.gdl
     gnome3.libgda gnome3.gtksourceview intltool itstool python ];
+
+  meta = with stdenv.lib; {
+    description = "Software development studio";
+    homepage = http://anjuta.org/;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/desktops/gnome-3/3.12/devtools/gdl/default.nix b/pkgs/desktops/gnome-3/3.12/devtools/gdl/default.nix
index d532125c03d2..1dae33cd4e91 100644
--- a/pkgs/desktops/gnome-3/3.12/devtools/gdl/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/devtools/gdl/default.nix
@@ -14,4 +14,11 @@ in stdenv.mkDerivation rec {
   };
 
   buildInputs = [ pkgconfig libxml2 gtk3 intltool ];
+
+  meta = with stdenv.lib; {
+    description = "Gnome docking library";
+    homepage = https://developer.gnome.org/gdl/;
+    license = [ licenses.gpl2 ];
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/desktops/gnome-3/3.12/misc/libgda/default.nix b/pkgs/desktops/gnome-3/3.12/misc/libgda/default.nix
index f0bdf01953c4..3944644a4536 100644
--- a/pkgs/desktops/gnome-3/3.12/misc/libgda/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/misc/libgda/default.nix
@@ -20,4 +20,11 @@ in stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ pkgconfig intltool itstool libxml2 gtk3 ];
+
+  meta = with stdenv.lib; {
+    description = "Database access library";
+    homepage = http://www.gnome-db.org/;
+    license = [ licenses.lgpl2 licenses.gpl2 ];
+    platforms = platforms.linux;
+  };
 }
