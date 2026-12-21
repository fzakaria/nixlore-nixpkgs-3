From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: fix static linking
Date: Mon, 21 Dec 2026 23:42:01 +0000
Message-ID: <605770.patch.6c1d2448e980@nixpkgs.nixlore.dev>
In-Reply-To: <605770@nixpkgs.nixlore.dev>
References: <605770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605770/commits/6c1d2448e9805e19e0c4166137854c3cd2197728
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ma/makeBinaryWrapper/package.nix | 7 +++++++
 pkgs/test/make-binary-wrapper/cross.nix       | 6 ++++++
 pkgs/test/make-binary-wrapper/default.nix     | 8 ++++----
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index c369119f16a1..c80cd421fed9 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -9,6 +9,9 @@
   sanitizers ? [ ],
 }:
 
+let
+  inherit (cc.stdenv) targetPlatform;
+in
 makeSetupHook {
   name = "make-binary-wrapper-hook";
   propagatedBuildInputs = [ dieHook ];
@@ -19,6 +22,10 @@ makeSetupHook {
       + lib.optionalString (
         cc.isClang && !cc.stdenv.hostPlatform.isDarwin
       ) "--ld-path=${cc.targetPrefix}ld"
+      # makeBinaryWrapper clears NIX_CFLAGS_LINK, including stdenv's static flags.
+      + lib.optionalString (targetPlatform.isStatic && !targetPlatform.isDarwin) (
+        " -static" + lib.optionalString targetPlatform.isOpenBSD " -pie"
+      )
     }";
   };
 
diff --git a/pkgs/test/make-binary-wrapper/cross.nix b/pkgs/test/make-binary-wrapper/cross.nix
index b2caae738cd8..00b97adc446b 100644
--- a/pkgs/test/make-binary-wrapper/cross.nix
+++ b/pkgs/test/make-binary-wrapper/cross.nix
@@ -27,4 +27,10 @@ runCommand "make-binary-wrapper-test-cross"
       echo "expected $expectedArch, got $arch"
       exit 1
     fi
+    ${lib.optionalString stdenv.hostPlatform.isStatic ''
+      if $READELF --program-headers "$out" | grep -q INTERP; then
+        echo "expected a statically linked wrapper"
+        exit 1
+      fi
+    ''}
   ''
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 1be690f86a75..79ce7127694b 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -46,6 +46,8 @@ let
 
       cp wrapper.c $out
     '';
+  crossPkgs =
+    pkgsCross.${if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"};
   tests =
     lib.genAttrs [
       "add-flags"
@@ -64,10 +66,8 @@ let
       "empty-segment"
     ] makeGoldenTest
     // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-      cross =
-        pkgsCross.${if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"}.callPackage
-          ./cross.nix
-          { };
+      cross = crossPkgs.callPackage ./cross.nix { };
+      static = crossPkgs.pkgsStatic.callPackage ./cross.nix { };
     };
 in
 
