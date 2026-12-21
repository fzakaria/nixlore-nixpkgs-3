From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openmolcas: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:09 +0000
Message-ID: <605516.patch.82fc3c580814@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/82fc3c58081447f57ffb2cded109d80b462cce35
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openmolcas/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/op/openmolcas/package.nix b/pkgs/by-name/op/openmolcas/package.nix
index d542e8263c30..e9177bd687b5 100644
--- a/pkgs/by-name/op/openmolcas/package.nix
+++ b/pkgs/by-name/op/openmolcas/package.nix
@@ -18,6 +18,7 @@
   boost188,
   libwignernj,
   autoPatchelfHook,
+  bashNonInteractive,
   enableQcmaquis ? true,
   # Note that the CASPT2 module is broken with MPI
   # See https://gitlab.com/Molcas/OpenMolcas/-/issues/169
@@ -92,8 +93,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace cmake/custom/nevpt2.cmake \
       --subst-var-by "nevpt2_src_url" "file://${nevpt2Src}"
+
+    # FindGSL of QCMaquis only looks for gsl-config in PATH
+    substituteInPlace cmake/custom/qcmaquis.cmake --replace-fail \
+      "-DCMAKE_SKIP_BUILD_RPATH=ON" \
+      "-DCMAKE_SKIP_BUILD_RPATH=ON -DGSL_CONFIG_EXECUTABLE=${lib.getDev gsl}/bin/gsl-config"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     gfortran
@@ -101,9 +110,14 @@ stdenv.mkDerivation (finalAttrs: {
     texliveMinimal
     makeWrapper
     autoPatchelfHook
+    python # Configures and installs pymolcas
+  ]
+  ++ lib.optionals enableMpi [
+    mpi # mpicc and mpifort for FindMPI
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of the version script
     hdf5-cpp
     python
     armadillo
