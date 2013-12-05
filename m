From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added gnome-menus-3
Date: Thu, 05 Dec 2013 08:17:47 +0000
Message-ID: <1329.patch.3c1fb8271843@nixpkgs.nixlore.dev>
In-Reply-To: <1329@nixpkgs.nixlore.dev>
References: <1329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1329/commits/3c1fb8271843528e58843ee3aea2db6ce82f21b8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/gnome-menus.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  6 ++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/gnome-menus.nix

diff --git a/pkgs/desktops/cinnamon/gnome-menus.nix b/pkgs/desktops/cinnamon/gnome-menus.nix
new file mode 100644
index 000000000000..fe332355626b
--- /dev/null
+++ b/pkgs/desktops/cinnamon/gnome-menus.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac304ad462b2..71bd2dc615c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9576,6 +9576,12 @@ let
 
   ### DESKTOP ENVIRONMENTS
 
+  cinnamon = recurseIntoAttrs rec{
+    callPackage=pkgs.newScope pkgs.cinnamon;
+    inherit (gnome3) gnome_common ; 
+    gnome_menus = callPackage ../desktops/cinnamon/gnome-menus.nix { } ;
+ };
+
   enlightenment = callPackage ../desktops/enlightenment { };
 
   e17 = recurseIntoAttrs (
