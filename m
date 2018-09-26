From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lc0-cuda: use cudatoolkit from cudnn
Date: Wed, 26 Sep 2018 14:38:40 +0000
Message-ID: <47392.patch.83b1e4dbc628@nixpkgs.nixlore.dev>
In-Reply-To: <47392@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392/commits/83b1e4dbc628292cb69248fa1da42fdbd7bc5df3
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lc0/default.nix      | 3 ++-
 pkgs/top-level/all-packages.nix | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/lc0/default.nix b/pkgs/games/lc0/default.nix
index 3b20ffdee864..2010c49222ad 100644
--- a/pkgs/games/lc0/default.nix
+++ b/pkgs/games/lc0/default.nix
@@ -3,7 +3,7 @@
   meson, ninja, pkgconfig,
   zlib, ispc,
   protobuf, protobufc, gtest,
-  useCUDA ? false, cudatoolkit ? null, cudnn ? null, symlinkJoin,
+  useCUDA ? false, cudnn ? null, symlinkJoin,
   useOpenCL ? false, opencl-headers ? null, ocl-icd ? null,
   useOpenBLAS ? false, openblas ? null
 }:
@@ -12,6 +12,7 @@ let
   version = "0.18.1";
   optionals = stdenv.lib.optionals;
   buildBackends = useCUDA || useOpenBLAS || useOpenCL;
+  cudatoolkit = cudnn.cudotoolkit or null;
 
   cuda-combined = symlinkJoin {
     name = "cuda-combined";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2440bf36d853..e4b170d1d58c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20354,7 +20354,6 @@ with pkgs;
 
   lc0-cuda = lc0.override {
     useCUDA = true;
-    cudatoolkit = cudatoolkit;
     cudnn = cudnn;
   };
 
