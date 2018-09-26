From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lc0: 0.18.0-rc1 -> 0.18.1
Date: Wed, 26 Sep 2018 14:38:39 +0000
Message-ID: <47392.patch.083c9988a7c3@nixpkgs.nixlore.dev>
In-Reply-To: <47392@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392/commits/083c9988a7c3764121574ae097d86be6a482c2ff
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lc0/default.nix      | 25 ++++++++++++++++---------
 pkgs/top-level/all-packages.nix | 12 ++++++------
 2 files changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/games/lc0/default.nix b/pkgs/games/lc0/default.nix
index 94d4a1c20dee..3b20ffdee864 100644
--- a/pkgs/games/lc0/default.nix
+++ b/pkgs/games/lc0/default.nix
@@ -3,18 +3,22 @@
   meson, ninja, pkgconfig,
   zlib, ispc,
   protobuf, protobufc, gtest,
-  buildBackends ? true,
-  useCUDA ? false, cudatoolkit ? null, cudnn ? null,
+  useCUDA ? false, cudatoolkit ? null, cudnn ? null, symlinkJoin,
   useOpenCL ? false, opencl-headers ? null, ocl-icd ? null,
   useOpenBLAS ? false, openblas ? null
 }:
 let
   pname = "lc0";
-  version = "0.18.0-rc1";
+  version = "0.18.1";
   optionals = stdenv.lib.optionals;
+  buildBackends = useCUDA || useOpenBLAS || useOpenCL;
+
+  cuda-combined = symlinkJoin {
+    name = "cuda-combined";
+    paths = [ cudatoolkit cudnn cudatoolkit.lib ];
+  };
 in
 
-assert buildBackends -> useCUDA || useOpenBLAS || useOpenCL;
 assert useCUDA -> cudatoolkit != null && cudnn != null;
 assert (useOpenBLAS || useOpenCL) -> openblas != null;
 assert useOpenCL -> opencl-headers != null && ocl-icd != null;
@@ -28,7 +32,7 @@ stdenv.mkDerivation {
     repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "18m5hmhc770b0m1p2ni8pl4dy9q81120cjxz9sag25inwn5vybc0";
+    sha256 = "05ipriwrm22zf3vkfibi45saji7aikgvfgw89lxs815k00qcv2fs";
   };
 
   nativeBuildInputs = [
@@ -45,20 +49,21 @@ stdenv.mkDerivation {
   ] ++ optionals useCUDA [
     # Cuda needs cudalibdirs set to a merger of the two cuda packages. Broken for now.
     "-Dcuda=true"
-    "-Dcudnn_libdirs=${cudatoolkit}/lib"
+    "-Dcudnn_libdirs=${cuda-combined}/lib"
+    "-Dcudnn_include=${cuda-combined}/include"
   ] ++ optionals useOpenBLAS [
     "-Dblas=true"
   ] ++ optionals (useOpenCL || useOpenBLAS) [
     "-Dopenblas_libdirs=${openblas}/lib"
+    "-Dopencl_include=${opencl-headers}/include"
   ] ++ optionals useOpenCL [
     "-Dopencl=true"
     "-Dopencl_libdirs=${ocl-icd}/lib"
-    "-Dopencl_include=${opencl-headers}/include"
   ];
 
   doCheck = gtest != null;
   checkPhase = ''
-    for test in /build/source/build/*_test
+    for test in ./*_test
     do
       $test
     done
@@ -73,6 +78,8 @@ stdenv.mkDerivation {
     license = licenses.gpl3;
     maintainers = with maintainers; [ synthetica ];
     platforms = platforms.linux;
-    broken = useCUDA;
+    # You shouldn't really use the random-backend build, but it is possible.
+    # cuDNN has to be updated before this works, 7.1.1 shoudl be enough.
+    broken = (useCUDA && stdenv.lib.versionOlder cudnn.version "7.1.1") || !buildBackends;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abc0201246e5..2440bf36d853 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20350,25 +20350,25 @@ with pkgs;
 
   kobodeluxe = callPackage ../games/kobodeluxe { };
 
-  lc0-cuda = callPackage ../games/lc0 {
+  lc0 = callPackage ../games/lc0 { };
+
+  lc0-cuda = lc0.override {
     useCUDA = true;
     cudatoolkit = cudatoolkit;
     cudnn = cudnn;
   };
 
-  lc0-openblas = callPackage ../games/lc0 {
+  lc0-openblas = lc0.override {
     useOpenBLAS = true;
     inherit openblas;
   };
 
-  lc0-opencl = callPackage ../games/lc0 {
+  lc0-opencl = lc0.override {
     useOpenCL = true;
     inherit opencl-headers ocl-icd;
   };
 
-  lc0-random = callPackage ../games/lc0 {
-    buildBackends = false;
-  };
+  lc0-random = lc0;
 
 
   lgogdownloader = callPackage ../games/lgogdownloader { };
