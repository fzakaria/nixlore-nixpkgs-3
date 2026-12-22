From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suitesparse-graphblas: Remove gcc-wrapper when not compiling with Jit
Date: Tue, 22 Dec 2026 02:02:24 +0000
Message-ID: <605813.patch.43b58a6375e1@nixpkgs.nixlore.dev>
In-Reply-To: <605813@nixpkgs.nixlore.dev>
References: <605813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605813/commits/43b58a6375e18d6541fc11569a97f5ccbea5b4ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222020224.dNzxYL9aa9igWwhrIYOfAM75tVrOd93T8jm-Du9VQJg@z>

(cherry picked from commit 68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0)
---
 pkgs/by-name/su/suitesparse-graphblas/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse-graphblas/package.nix b/pkgs/by-name/su/suitesparse-graphblas/package.nix
index b4e6bb8fedfb..c4da456259cf 100644
--- a/pkgs/by-name/su/suitesparse-graphblas/package.nix
+++ b/pkgs/by-name/su/suitesparse-graphblas/package.nix
@@ -5,8 +5,9 @@
   cmake,
   gnum4,
   writableTmpDirAsHomeHook,
+  removeReferencesTo,
+  useJit ? !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64),
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "suitesparse-graphblas";
   version = "10.5.3";
@@ -27,12 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     gnum4
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.optional (!useJit) removeReferencesTo;
+
+  postFixup = lib.optionalString (!useJit) ''
+    remove-references-to -t ${stdenv.cc} $out/lib/libgraphblas${stdenv.hostPlatform.extensions.sharedLibrary}.${finalAttrs.version}
+  '';
 
+  disallowedReferences = lib.optional (!useJit) stdenv.cc;
   cmakeFlags = [
-    (lib.cmakeBool "GRAPHBLAS_USE_JIT" (
-      !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
-    ))
+    (lib.cmakeBool "GRAPHBLAS_USE_JIT" useJit)
   ];
 
   meta = {
