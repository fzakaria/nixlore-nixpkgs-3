From: "C0DEHERO" <codehero@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxelands: added 1504.01
Date: Sun, 17 May 2015 03:39:26 +0000
Message-ID: <7865.patch.e662b2a72fc8@nixpkgs.nixlore.dev>
In-Reply-To: <7865@nixpkgs.nixlore.dev>
References: <7865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7865/commits/e662b2a72fc840310965da54c3490016cd9baddf
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/voxelands/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/games/voxelands/default.nix

diff --git a/pkgs/games/voxelands/default.nix b/pkgs/games/voxelands/default.nix
new file mode 100644
index 000000000000..f4795461b1cd
--- /dev/null
+++ b/pkgs/games/voxelands/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, cmake, irrlicht, libpng, bzip2, sqlite,
+  libjpeg, libXxf86vm, mesa, openal, libvorbis, x11, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "voxelands-${version}";
+  version = "1504.01";
+
+  src = fetchurl {
+      url = "http://voxelands.com/downloads/${name}-src.tar.bz2";
+      sha256 = "17jv2pz0mbkkf7jw3jcpix8hb46b382hc7vki42n9rrdynydq5zp";
+  };
+  
+  cmakeFlags = [
+    "-DIRRLICHT_INCLUDE_DIR=${irrlicht}/include/irrlicht"
+    "-DCMAKE_C_FLAGS_RELEASE=-DNDEBUG"
+    "-DCMAKE_CXX_FLAGS_RELEASE=-DNDEBUG"
+  ];
+
+  buildInputs = [
+    cmake irrlicht libpng bzip2 libjpeg sqlite
+    libXxf86vm mesa openal libvorbis x11 pkgconfig
+  ];
+
+  meta = {
+    homepage = http://voxelands.com/;
+    description = "Infinite-world block sandbox game based on Minetest";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00737083a7b3..8cd2f07f9620 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13150,6 +13150,10 @@ let
 
   vessel = callPackage_i686 ../games/vessel { };
 
+  voxelands = callPackage ../games/voxelands {
+    libpng = libpng12;
+  };
+
   warmux = callPackage ../games/warmux { };
 
   warsow = callPackage ../games/warsow {
