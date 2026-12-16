From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suitesparse-graphblas: Remove gcc-wrapper when not compiling with Jit
Date: Wed, 16 Dec 2026 18:31:50 +0000
Message-ID: <603331.patch.68e07b5986d8@nixpkgs.nixlore.dev>
In-Reply-To: <603331@nixpkgs.nixlore.dev>
References: <603331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603331/commits/68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
