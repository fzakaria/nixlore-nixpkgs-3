From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] libopenshot: fix cuda build
Date: Sat, 26 Dec 2026 20:32:08 +0000
Message-ID: <607759.patch.144ad14c02c5@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/144ad14c02c5b92627f8273e97dc716a0ab9ae19
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libopenshot/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
index 681ac667ee60..8df0e9f846fb 100644
--- a/pkgs/by-name/li/libopenshot/package.nix
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -7,6 +7,7 @@
   cmake,
   cppzmq,
   ctestCheckHook,
+  cudaPackages,
   doxygen,
   # FIXME: unpin when libopenshot supports ffmpeg 9 (AVCodec.{pix_fmts,sample_fmts,...} removed)
   ffmpeg_8,
@@ -50,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     protobuf
     swig
+  ]
+  ++ lib.optionals opencv4.cudaSupport [
+    cudaPackages.cuda_nvcc
   ];
 
   buildInputs = [
@@ -74,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     llvmPackages.openmp
+  ]
+  ++ lib.optionals opencv4.cudaSupport [
+    cudaPackages.cuda_cudart
   ];
 
   strictDeps = true;
