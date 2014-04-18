From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] gnome3: moved gtksourceview from desktop/ to core/
Date: Fri, 18 Apr 2014 23:26:54 +0000
Message-ID: <2315.patch.8f1b59189dc8@nixpkgs.nixlore.dev>
In-Reply-To: <2315@nixpkgs.nixlore.dev>
References: <2315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2315/commits/8f1b59189dc8f919001b298a66870788cfe4697d
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/core/gtksourceview/default.nix    | 19 +++++++++++++++++++
 pkgs/desktops/gnome-3/default.nix             |  3 ++-
 .../gnome-3/desktop/gtksourceview/default.nix | 19 -------------------
 3 files changed, 21 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/core/gtksourceview/default.nix
 delete mode 100644 pkgs/desktops/gnome-3/desktop/gtksourceview/default.nix

diff --git a/pkgs/desktops/gnome-3/core/gtksourceview/default.nix b/pkgs/desktops/gnome-3/core/gtksourceview/default.nix
new file mode 100644
index 000000000000..900bb2c922bb
--- /dev/null
+++ b/pkgs/desktops/gnome-3/core/gtksourceview/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, pkgconfig, atk, cairo, glib, gtk3, pango
+, libxml2Python, perl, intltool, gettext }:
+
+stdenv.mkDerivation rec {
+  name = "gtksourceview-${version}";
+  version = "3.10.1";
+
+  src = fetchurl {
+    url = "https://download.gnome.org/sources/gtksourceview/3.10/gtksourceview-${version}.tar.xz";
+    sha256 = "008bzfr1s6ywpj8c8qx7495lz9g0ziccwbxg88s0l4dl6bw49piq";
+  };
+
+  buildInputs = [ pkgconfig atk cairo glib gtk3 pango
+                  libxml2Python perl intltool gettext ];
+
+  meta = with stdenv.lib; {
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index d45b86ccdf27..204c3fa4bf7e 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -96,6 +96,8 @@ rec {
 
   gsettings_desktop_schemas = callPackage ./core/gsettings-desktop-schemas { };
 
+  gtksourceview = callPackage ./core/gtksourceview { };
+
   gucharmap = callPackage ./core/gucharmap { };
 
   gvfs = pkgs.gvfs.override { gnome = pkgs.gnome3; };
@@ -151,7 +153,6 @@ rec {
 
   gnome_desktop = callPackage ./desktop/gnome-desktop { };
 
-  gtksourceview = callPackage ./desktop/gtksourceview { };
 
   # scrollkeeper replacement
   rarian = callPackage ./desktop/rarian { };
diff --git a/pkgs/desktops/gnome-3/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-3/desktop/gtksourceview/default.nix
deleted file mode 100644
index 900bb2c922bb..000000000000
--- a/pkgs/desktops/gnome-3/desktop/gtksourceview/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, atk, cairo, glib, gtk3, pango
-, libxml2Python, perl, intltool, gettext }:
-
-stdenv.mkDerivation rec {
-  name = "gtksourceview-${version}";
-  version = "3.10.1";
-
-  src = fetchurl {
-    url = "https://download.gnome.org/sources/gtksourceview/3.10/gtksourceview-${version}.tar.xz";
-    sha256 = "008bzfr1s6ywpj8c8qx7495lz9g0ziccwbxg88s0l4dl6bw49piq";
-  };
-
-  buildInputs = [ pkgconfig atk cairo glib gtk3 pango
-                  libxml2Python perl intltool gettext ];
-
-  meta = with stdenv.lib; {
-    platforms = platforms.linux;
-  };
-}
