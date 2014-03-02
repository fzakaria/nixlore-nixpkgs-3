From: "Jacob Hinkle" <jacob.hinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] Added sharedLibs option to ITK
Date: Sun, 02 Mar 2014 12:03:32 +0000
Message-ID: <1866.patch.f5edf3244f0e@nixpkgs.nixlore.dev>
In-Reply-To: <1866@nixpkgs.nixlore.dev>
References: <1866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1866/commits/f5edf3244f0eb88165d18982a8d11266d65839c2
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
index bfe10490fc7f..478cc4a38647 100644
--- a/pkgs/development/libraries/itk/default.nix
+++ b/pkgs/development/libraries/itk/default.nix
@@ -1,14 +1,18 @@
-{stdenv, fetchurl, cmake, libX11, libuuid, xz}:
+{stdenv, fetchurl, cmake, libX11, libuuid, xz, sharedLibs ? false}:
 
 stdenv.mkDerivation rec {
-  name = "itk-4.0.0";
+  name = "itk${stdenv.lib.optionalString sharedLibs ''-shared''}-4.0.0";
 
   src = fetchurl {
     url = mirror://sourceforge/itk/InsightToolkit-4.0.0.tar.xz;
     sha256 = "05z49sw612cbyiaghcsda0xylrkf06jh81ql79si5632w1hpgbd9";
   };
 
-  cmakeFlags = [ "-DBUILD_TESTING=OFF" "-DBUILD_EXAMPLES=OFF" ];
+  cmakeFlags = [ "-DBUILD_TESTING=OFF" "-DBUILD_EXAMPLES=OFF" ]
+    ++ stdenv.lib.optional sharedLibs [
+  "-DBUILD_SHARED_LIBS=ON"
+  "-DCMAKE_CXX_FLAGS=-fPIC"
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 987d94029d0c..1b81f9c13818 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4567,6 +4567,8 @@ let
 
   itk = callPackage ../development/libraries/itk { };
 
+  itkShared = itk.override { sharedLibs = true; };
+
   jamp = builderDefsPackage ../games/jamp {
     inherit mesa SDL SDL_image SDL_mixer;
   };
