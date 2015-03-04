From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixed licenses, fixed platform, renamed packages
Date: Wed, 04 Mar 2015 02:17:11 +0000
Message-ID: <6654.patch.8a732aecb829@nixpkgs.nixlore.dev>
In-Reply-To: <6654@nixpkgs.nixlore.dev>
References: <6654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6654/commits/8a732aecb82917185c98f60a5fefd0157d976549
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/numix-icon-theme-circle/default.nix |  3 ++-
 pkgs/data/icons/numix-icon-theme/default.nix  |  3 ++-
 .../themes/gtk3/numix-gtk-theme/default.nix   | 25 +++++++++++++++++++
 pkgs/misc/themes/gtk3/numix/default.nix       | 24 ------------------
 pkgs/top-level/all-packages.nix               |  6 ++---
 5 files changed, 32 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
 delete mode 100644 pkgs/misc/themes/gtk3/numix/default.nix

diff --git a/pkgs/data/icons/numix-icon-theme-circle/default.nix b/pkgs/data/icons/numix-icon-theme-circle/default.nix
index 927812e43886..ef7c5476fc61 100644
--- a/pkgs/data/icons/numix-icon-theme-circle/default.nix
+++ b/pkgs/data/icons/numix-icon-theme-circle/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Numix icon theme (circle version)";
     homepage = https://numixproject.org;
-    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
index fa4139492cab..cd515f11f5df 100644
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ b/pkgs/data/icons/numix-icon-theme/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Numix icon theme";
     homepage = https://numixproject.org;
-    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix b/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
new file mode 100644
index 000000000000..ed6254a3e221
--- /dev/null
+++ b/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "2.2.3";
+  name = "numix-gtk-theme-${version}";
+  
+  src = fetchurl {
+    url = "https://github.com/shimmerproject/Numix/archive/v${version}.tar.gz";
+    sha256 = "b0acc2d81300b898403766456d3406304553cc7016677381f3179dbeb1192a2d";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -dm 755 $out/usr/share/themes/Numix
+    cp -dr --no-preserve='ownership' {LICENSE,CREDITS,index.theme,gtk-2.0,gtk-3.0,metacity-1,openbox-3,unity,xfce-notify-4.0,xfwm4} $out/usr/share/themes/Numix/
+  '';
+  
+  meta = {
+    description = "Numix GTK theme";
+    homepage = https://numixproject.org;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/misc/themes/gtk3/numix/default.nix b/pkgs/misc/themes/gtk3/numix/default.nix
deleted file mode 100644
index 1a9077d36caf..000000000000
--- a/pkgs/misc/themes/gtk3/numix/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  version = "2.2.3";
-  name = "numix-${version}";
-  
-  src = fetchurl {
-    url = "https://github.com/shimmerproject/Numix/archive/v${version}.tar.gz";
-    sha256 = "b0acc2d81300b898403766456d3406304553cc7016677381f3179dbeb1192a2d";
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    install -dm 755 $out/usr/share/themes/Numix
-    cp -dr --no-preserve='ownership' {LICENSE,CREDITS,index.theme,gtk-2.0,gtk-3.0,metacity-1,openbox-3,unity,xfce-notify-4.0,xfwm4} $out/usr/share/themes/Numix/
-  '';
-  
-  meta = {
-    description = "Numix GTK theme";
-    homepage = https://numixproject.org;
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e4cfbdf7bbd..3998b4ab87c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9527,9 +9527,9 @@ let
 
   nafees = callPackage ../data/fonts/nafees { };
 
-  numix_icon_theme = callPackage ../data/icons/numix-icon-theme { };
+  numix-icon-theme = callPackage ../data/icons/numix-icon-theme { };
 
-  numix_icon_theme_circle = callPackage ../data/icons/numix-icon-theme-circle { };
+  numix-icon-theme-circle = callPackage ../data/icons/numix-icon-theme-circle { };
 
   oldstandard = callPackage ../data/fonts/oldstandard { };
 
@@ -12841,7 +12841,7 @@ let
 
   mate-themes = callPackage ../misc/themes/mate-themes { };
 
-  numix = callPackage ../misc/themes/gtk3/numix { };
+  numix-gtk-theme = callPackage ../misc/themes/gtk3/numix-gtk-theme { };
 
   plasma52 = recurseIntoAttrs (callPackage ../desktops/plasma-5.2 {
     qt5 = qt54;
