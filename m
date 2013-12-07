From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] give gnome-menus a better place
Date: Sat, 07 Dec 2013 09:10:46 +0000
Message-ID: <1339.patch.7f62dd42f3f4@nixpkgs.nixlore.dev>
In-Reply-To: <1339@nixpkgs.nixlore.dev>
References: <1339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1339/commits/7f62dd42f3f44f2af8ff026c96ce91d15e1d594b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/gnome-menus.nix        | 24 -------------------
 .../gnome-3/core/gnome-menus/default .nix     | 24 +++++++++++++++++++
 pkgs/desktops/gnome-3/default.nix             |  2 ++
 pkgs/top-level/all-packages.nix               |  6 -----
 4 files changed, 26 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/desktops/cinnamon/gnome-menus.nix
 create mode 100644 pkgs/desktops/gnome-3/core/gnome-menus/default .nix

diff --git a/pkgs/desktops/cinnamon/gnome-menus.nix b/pkgs/desktops/cinnamon/gnome-menus.nix
deleted file mode 100644
index fe332355626b..000000000000
--- a/pkgs/desktops/cinnamon/gnome-menus.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, intltool, pkgconfig, glib}: 
-let
-  version = "3.10.1";
-in
-stdenv.mkDerivation {
-  name = "gnome-menus-${version}";
-  
-    src = fetchurl {
-    url = "http://ftp.gnome.org/pub/gnome/sources/gnome-menus/3.10/gnome-menus-3.10.1.tar.xz";
-    sha256 = "0wcacs1vk3pld8wvrwq7fdrm11i56nrajkrp6j1da6jc4yx0m5a6";
-  };
-  
-  
-  preBuild = "patchShebangs ./scripts";
-
-  buildInputs=[ intltool pkgconfig glib ];
-
-  meta = {
-    homepage = "http://www.gnome.org";
-    description = "Gnome menu specification " ;
-
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome-3/core/gnome-menus/default .nix b/pkgs/desktops/gnome-3/core/gnome-menus/default .nix
new file mode 100644
index 000000000000..fe332355626b
--- /dev/null
+++ b/pkgs/desktops/gnome-3/core/gnome-menus/default .nix	
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, intltool, pkgconfig, glib}: 
+let
+  version = "3.10.1";
+in
+stdenv.mkDerivation {
+  name = "gnome-menus-${version}";
+  
+    src = fetchurl {
+    url = "http://ftp.gnome.org/pub/gnome/sources/gnome-menus/3.10/gnome-menus-3.10.1.tar.xz";
+    sha256 = "0wcacs1vk3pld8wvrwq7fdrm11i56nrajkrp6j1da6jc4yx0m5a6";
+  };
+  
+  
+  preBuild = "patchShebangs ./scripts";
+
+  buildInputs=[ intltool pkgconfig glib ];
+
+  meta = {
+    homepage = "http://www.gnome.org";
+    description = "Gnome menu specification " ;
+
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index 8af6d65420a6..13fca9f0ab04 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -24,6 +24,8 @@ rec {
 
   gnome_icon_theme = callPackage ./core/gnome-icon-theme { };
 
+  gnome-menus = callPackage ../core/gnome-menus{ } ; 
+
   gnome_keyring = callPackage ./core/gnome-keyring { };
   libgnome_keyring = callPackage ./core/libgnome-keyring { };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71bd2dc615c0..ac304ad462b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9576,12 +9576,6 @@ let
 
   ### DESKTOP ENVIRONMENTS
 
-  cinnamon = recurseIntoAttrs rec{
-    callPackage=pkgs.newScope pkgs.cinnamon;
-    inherit (gnome3) gnome_common ; 
-    gnome_menus = callPackage ../desktops/cinnamon/gnome-menus.nix { } ;
- };
-
   enlightenment = callPackage ../desktops/enlightenment { };
 
   e17 = recurseIntoAttrs (
