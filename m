From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] clutter-gtk_0_10: remove unused version
Date: Sun, 25 Sep 2016 15:10:19 +0000
Message-ID: <18955.patch.31bbc58c7a04@nixpkgs.nixlore.dev>
In-Reply-To: <18955@nixpkgs.nixlore.dev>
References: <18955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18955/commits/31bbc58c7a046bf49a1f635e9d81e7f10c63ad2a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/clutter-gtk/0.10.8.nix          | 31 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/libraries/clutter-gtk/0.10.8.nix

diff --git a/pkgs/development/libraries/clutter-gtk/0.10.8.nix b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
deleted file mode 100644
index a3cdbbf28272..000000000000
--- a/pkgs/development/libraries/clutter-gtk/0.10.8.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, clutter, gtk2 }:
-
-stdenv.mkDerivation rec {
-  name = "clutter-gtk-0.10.8";
-
-  src = fetchurl {
-    urls = [
-      "http://download.gnome.org/sources/clutter-gtk/0.10/${name}.tar.bz2"
-      "http://source.clutter-project.org/sources/clutter-gtk/0.10/${name}.tar.bz2"
-      ];
-    sha256 = "0508x1jfnlq0zhgscysvfa7i7ljkzm23d2myikvdjwc8ar8zjrvq";
-  };
-
-  propagatedBuildInputs = [ clutter gtk2 ];
-  nativeBuildInputs = [ pkgconfig ];
-
-  configureFlags = [ "--disable-introspection" ]; # not needed anywhere AFAIK
-
-  postBuild = "rm -rf $out/share/gtk-doc";
-
-  meta = {
-    description = "Clutter-GTK";
-
-    homepage = http://www.clutter-project.org/;
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-
-    maintainers = [ ];
-    platforms = stdenv.lib.platforms.gnu;  # arbitrary choice
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 662afdb8e1d1..c9a704bade0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7260,7 +7260,6 @@ in
   };
 
   clutter_gtk = callPackage ../development/libraries/clutter-gtk { };
-  clutter_gtk_0_10 = callPackage ../development/libraries/clutter-gtk/0.10.8.nix { };
   clutter_gtk_1_6 = callPackage ../development/libraries/clutter-gtk/1.6.nix {
     clutter = clutter_1_22;
   };
