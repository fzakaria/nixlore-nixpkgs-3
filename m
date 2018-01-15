From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mrtrix3: enable parallel building.
Date: Mon, 15 Jan 2018 08:06:46 +0000
Message-ID: <33892.patch.c2bdd52e5105@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/c2bdd52e5105c7d6e7959a1cf30100d1456c593f
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/imaging/mrtrix/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/imaging/mrtrix/default.nix b/pkgs/applications/science/imaging/mrtrix/default.nix
index abef8497f820..77f7a33c8f7f 100644
--- a/pkgs/applications/science/imaging/mrtrix/default.nix
+++ b/pkgs/applications/science/imaging/mrtrix/default.nix
@@ -37,9 +37,11 @@ stdenv.mkDerivation rec {
 
   EIGEN_CFLAGS = "-isystem ${eigen}/include/eigen3";
   dontAddPrefix = true;
+  enableParallelBuilding = true;
+  # We need qmake, but don't actually use qmakeConfigurePhase
   configurePhase = ''
-    patchShebangs .
     runHook preConfigure
+    patchShebangs .
     LD=$CXX ./configure
   '';
   buildPhase = ''
@@ -50,7 +52,6 @@ stdenv.mkDerivation rec {
     fi
     ./build
   '';
-  enableParallelBuilding = false;
   installPhase = ''
     mkdir -p $out
     mv release/{bin,lib} $out
