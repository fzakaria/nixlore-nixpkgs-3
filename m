From: "Danny Bautista" <pyrolagus@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove Voxelands package
Date: Sat, 08 Jun 2019 02:15:37 +0000
Message-ID: <62849.patch.b0738cfa1aee@nixpkgs.nixlore.dev>
In-Reply-To: <62849@nixpkgs.nixlore.dev>
References: <62849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62849/commits/b0738cfa1aeeeb0c2083dc4049aff42a1a4551e5
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/voxelands/default.nix | 31 -------------------------------
 pkgs/top-level/all-packages.nix  |  4 ----
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/games/voxelands/default.nix

diff --git a/pkgs/games/voxelands/default.nix b/pkgs/games/voxelands/default.nix
deleted file mode 100644
index c1a9a2a7defb..000000000000
--- a/pkgs/games/voxelands/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, cmake, irrlicht, libpng, bzip2, sqlite
-, libjpeg, libXxf86vm, libGLU_combined, openal, libvorbis, xlibsWrapper, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  name = "voxelands-${version}";
-  version = "1512.00";
-
-  src = fetchurl {
-    url = "http://voxelands.com/downloads/${name}-src.tar.bz2";
-    sha256 = "0bims0y0nyviv2f2nxfj37s3258cjbfp9xd97najz0yylnk3qdfw";
-  };
-
-  cmakeFlags = [
-    "-DIRRLICHT_INCLUDE_DIR=${irrlicht}/include/irrlicht"
-    "-DCMAKE_C_FLAGS_RELEASE=-DNDEBUG"
-    "-DCMAKE_CXX_FLAGS_RELEASE=-DNDEBUG"
-  ];
-
-  buildInputs = [
-    cmake irrlicht libpng bzip2 libjpeg sqlite
-    libXxf86vm libGLU_combined openal libvorbis xlibsWrapper pkgconfig
-  ];
-
-  meta = with stdenv.lib; {
-    homepage = http://voxelands.com/;
-    description = "Infinite-world block sandbox game based on Minetest";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35e3a7b73824..2cc359c7e2d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21976,10 +21976,6 @@ in
 
   vms-empire = callPackage ../games/vms-empire { };
 
-  voxelands = callPackage ../games/voxelands {
-    libpng = libpng12;
-  };
-
   warmux = callPackage ../games/warmux { };
 
   warsow-engine = callPackage ../games/warsow/engine.nix { };
