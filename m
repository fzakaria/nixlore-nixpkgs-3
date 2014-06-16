From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] agda: upgrade to 2.4.0
Date: Mon, 16 Jun 2014 21:04:17 +0000
Message-ID: <2981.patch.93e605373ab9@nixpkgs.nixlore.dev>
In-Reply-To: <2981@nixpkgs.nixlore.dev>
References: <2981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2981/commits/93e605373ab916e579420f477344d57a4a0e3204
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/agda/agda.nix | 18 ++++++++++--------
 pkgs/top-level/haskell-packages.nix      |  4 +++-
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/agda/agda.nix b/pkgs/development/compilers/agda/agda.nix
index 5a1f00a995ce..cb2f311d8c9f 100644
--- a/pkgs/development/compilers/agda/agda.nix
+++ b/pkgs/development/compilers/agda/agda.nix
@@ -1,22 +1,24 @@
-{ cabal, alex, binary, deepseq, emacs, filepath, geniplate, happy
-, hashable, hashtables, haskeline, haskellSrcExts, mtl, parallel
-, QuickCheck, text, time, unorderedContainers, xhtml, zlib
+{ cabal, alex, binary, boxes, dataHash, deepseq, emacs, equivalence
+, filepath, geniplate, happy, hashable, hashtables, haskeline
+, haskellSrcExts, mtl, parallel, QuickCheck, STMonadTrans, strict
+, text, time, transformers, unorderedContainers, xhtml, zlib
 }:
 
 cabal.mkDerivation (self: {
   pname = "Agda";
-  version = "2.3.2.2";
-  sha256 = "0zr2rg2yvq6pqg69c6h7hqqpc5nj8prfhcvj5p2alkby0vs110qc";
+  version = "2.4.0";
+  sha256 = "0w8fxfg4b2w7d2k7zanimcg90h240rm5smm5m4i0ydr8zw8zv3yn";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
-    binary deepseq filepath geniplate hashable hashtables haskeline
-    haskellSrcExts mtl parallel QuickCheck text time
+    binary boxes dataHash deepseq equivalence filepath geniplate
+    hashable hashtables haskeline haskellSrcExts mtl parallel
+    QuickCheck STMonadTrans strict text time transformers
     unorderedContainers xhtml zlib
   ];
   buildTools = [ alex emacs happy ];
-  jailbreak = true;
   postInstall = ''
+    $out/bin/agda $out/share/Agda-*/lib/prim/Agda/Primitive.agda
     $out/bin/agda-mode compile
   '';
   meta = {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index c88b52504cd3..e02b8edf8b9c 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2598,7 +2598,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   # Compilers.
 
-  Agda = callPackage ../development/compilers/agda/agda.nix { QuickCheck = self.QuickCheck_2_6; };
+  Agda = callPackage ../development/compilers/agda/agda.nix {
+    binary = self.binary_0_7_2_1;
+  };
   AgdaStdlib = callPackage ../development/compilers/agda/stdlib.nix {};
 
   uhc = callPackage ../development/compilers/uhc {};
