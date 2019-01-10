From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/64] mxnet: fix build with gcc8
Date: Thu, 10 Jan 2019 15:22:25 +0000
Message-ID: <53760.patch.f959c997fd12@nixpkgs.nixlore.dev>
In-Reply-To: <53760@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760/commits/f959c997fd1221a3ca8bf6d5fc4a26eac2c7d3bb
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mxnet/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                  | 1 +
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
index 4acec03f43fd..7160769a762c 100644
--- a/pkgs/applications/science/math/mxnet/default.nix
+++ b/pkgs/applications/science/math/mxnet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchgit, bash, cmake
+{ stdenv, lib, fetchgit, bash, cmake, pkgconfig
 , opencv, gtest, openblas, liblapack, perl
 , cudaSupport ? false, cudatoolkit, nvidia_x11
 , cudnnSupport ? false, cudnn
@@ -16,14 +16,14 @@ stdenv.mkDerivation rec {
     sha256 = "06vk4q7bh17sjhnr72bzmggcqlp2injnsah5yflklg360p7vpijj";
   };
 
-  nativeBuildInputs = [ cmake perl ];
+  nativeBuildInputs = [ cmake perl pkgconfig ];
 
   buildInputs = [ opencv gtest openblas liblapack ]
               ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
               ++ lib.optional cudnnSupport cudnn;
 
-  cmakeFlags =
-    (if cudaSupport then [
+  cmakeFlags = [ "-DBLAS=open" "-DUSE_MKLDNN=0" ]
+    ++ (if cudaSupport then [
       "-DCUDA_ARCH_NAME=All"
       "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
     ] else [ "-DUSE_CUDA=OFF" ])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b28a5a11ad9..dc357b8a337b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22025,6 +22025,7 @@ in
     cudaSupport = config.cudaSupport or false;
     cudnnSupport = cudaSupport;
     inherit (linuxPackages) nvidia_x11;
+    opencv = opencv3;
   };
 
   wxmaxima = callPackage ../applications/science/math/wxmaxima { wxGTK = wxGTK30; };
