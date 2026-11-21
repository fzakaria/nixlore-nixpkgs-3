From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] tamarin-prover: build with default GHC
Date: Sat, 21 Nov 2026 12:31:41 +0000
Message-ID: <591265.patch.be32464103ac@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/be32464103ac119ac136e93fab7b7ed14f363dc3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tamarin-prover/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tamarin-prover/package.nix b/pkgs/by-name/ta/tamarin-prover/package.nix
index a1b46a8bd22a..0d33f7b9a43a 100644
--- a/pkgs/by-name/ta/tamarin-prover/package.nix
+++ b/pkgs/by-name/ta/tamarin-prover/package.nix
@@ -1,8 +1,9 @@
 {
-  haskell,
+  haskellPackages,
   fetchFromGitHub,
   lib,
   stdenv,
+  fetchpatch,
   # the following are non-haskell dependencies
   makeWrapper,
   which,
@@ -13,10 +14,6 @@
 }:
 
 let
-  # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
-  # https://github.com/sebastiaanvisser/fclabels/issues/46
-  haskellPackages = haskell.packages.ghc96;
-
   inherit (haskellPackages) mkDerivation;
 
   version = "1.12.0";
@@ -163,6 +160,14 @@ in
 mkDerivation (
   common "tamarin-prover" src
   // {
+    patches = [
+      (fetchpatch {
+        name = "fix-build-with-ghc-9.8+";
+        url = "https://github.com/tamarin-prover/tamarin-prover/commit/601373756286a55a2b206b903d4f9829e4e254fd.patch";
+        hash = "sha256-sv7KZa9+s2ZlLcV3xl1E1ihJ/Ybj4crG9m7gfrpvW+Q=";
+      })
+    ];
+
     isLibrary = false;
     isExecutable = true;
 
