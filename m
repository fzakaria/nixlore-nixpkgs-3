From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.numba: enable to build with Numpy 2.6.0
Date: Tue, 29 Dec 2026 10:50:54 +0000
Message-ID: <608874.patch.8b29b862cce1@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/8b29b862cce13534c8112d56aaae7c7807098527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 6fc793f46ad1..b69b12d5766e 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   replaceVars,
 
@@ -75,7 +76,25 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-HGPXdaGtX9sNU9UsLUenazGyf9oUTzD1ocrG+DID+6w=";
   };
 
-  patches = lib.optionals cudaSupport [
+  patches = [
+    # NumPy's upper bound exists only on upstream's release branches, never on
+    # `main`, where it is injected by the release pinning commit reverted here.
+    # Numba 0.68.1 therefore refuses NumPy >= 2.6 at import time and in its
+    # metadata, even though nothing is known to be broken. `meta.yaml` is left
+    # out of the revert: it is the conda recipe, and its single hunk also
+    # carries llvmlite pins.
+    (fetchpatch {
+      name = "numba-unpin-numpy-upper-bound.patch";
+      url = "https://github.com/numba/numba/commit/e9d304e57a15240de8ab48b00dad4ca981c6c265.patch?full_index=1";
+      includes = [
+        "numba/__init__.py"
+        "setup.py"
+      ];
+      revert = true;
+      hash = "sha256-vxUj5Bvd5zlIWWcgb8QSeMr70iN4DJHCAeLx+zh16g0=";
+    })
+  ]
+  ++ lib.optionals cudaSupport [
     # Hardcode the paths of the NVIDIA libraries which numba looks up at runtime, instead of
     # relying on its discovery heuristics (conda environment, `CUDA_HOME`, `/usr/local/cuda`, ...)
     (replaceVars ./nvidia-libs-paths.patch {
