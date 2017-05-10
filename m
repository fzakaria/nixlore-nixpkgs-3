From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmvs: simplify expression
Date: Wed, 10 May 2017 12:33:14 +0000
Message-ID: <25672.patch.a8d34e9323df@nixpkgs.nixlore.dev>
In-Reply-To: <25672@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672/commits/a8d34e9323df3e97209794383bb28fe08fd06f92
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 32 +++++++++----------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 4248979aa93c..a2f5ebbbeae2 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -18,12 +18,17 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  cmakeFlags = [
-    "-DCMAKE_CXX_FLAGS=-std=c++11"
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DVCG_DIR=${vcg}"
-    "-DCERES_DIR=${ceres-solver}/lib/cmake/Ceres/"
-  ];
+  preConfigure = ''
+    cmakeFlagsArray=(
+      $cmakeFlagsArray
+      "-DCMAKE_CXX_FLAGS=-std=c++11"
+      "-DBUILD_SHARED_LIBS=ON"
+      "-DBUILD_STATIC_RUNTIME=ON"
+      "-DINSTALL_BIN_DIR=$out/bin"
+      "-DVCG_DIR=${vcg}"
+      "-DCERES_DIR=${ceres-solver}/lib/cmake/Ceres/"
+    )
+  '';
 
   cmakeDir = "./";
 
@@ -31,18 +36,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    mkdir -p $out/bin $out/lib $out/include
-    make install
-    mv $out/bin/OpenMVS/* $out/bin/
-    rm -rf $out/bin/OpenMVS/
-  '';
-
-  meta = {
+  meta = with stdenv.lib; {
     description = "A library for computer-vision scientists and especially targeted to the Multi-View Stereo reconstruction community";
     homepage = http://cdcseacave.github.io/openMVS/;
-    license = stdenv.lib.licenses.agpl3;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ mdaiter ];
+    license = licenses.agpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mdaiter ];
   };
 }
