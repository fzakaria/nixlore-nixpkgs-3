From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskell: use ghc861 for core libraries
Date: Tue, 10 Jul 2018 19:16:03 +0000
Message-ID: <43300.patch.d8c1f19acc45@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300/commits/d8c1f19acc45d68968a2a23bd0ad7acdb5b04990
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc8.2.2 apparently doesn’t like moving rts from its original
location. Hopefully this was fixed in ghc 8.6.1.
---
 pkgs/development/compilers/ghc/8.2.2.nix | 34 ---------------------
 pkgs/development/compilers/ghc/8.6.1.nix | 39 ++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index 68f707843697..d740a7ee673b 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -228,40 +228,6 @@ stdenv.mkDerivation rec {
 
     # Our Cabal compiler name
     haskellCompilerName = "ghc-8.2.2";
-
-    # Libraries included in this Haskell compiler
-    libraries = [
-      "rts"
-
-      "Cabal-2.0.1.0"
-      "array-0.5.2.0"
-      "base-4.10.1.0"
-      "binary-0.8.5.1"
-      "bytestring-0.10.8.2"
-      "containers-0.5.10.2"
-      "deepseq-1.4.3.0"
-      "directory-1.3.0.2"
-      "filepath-1.4.1.2"
-      "ghc-8.2.2"
-      "ghc-boot-8.2.2"
-      "ghc-boot-th-8.2.2"
-      "ghc-compact-0.1.0.0"
-      "ghc-prim-0.5.1.1"
-      "ghci-8.2.2"
-      "haskeline-0.7.4.0"
-      "hoopl-3.10.2.2"
-      "hpc-0.6.0.3"
-      "integer-gmp-1.0.1.0"
-      "pretty-1.1.3.3"
-      "process-1.6.1.0"
-      "template-haskell-2.12.0.0"
-      "terminfo-0.4.1.0"
-      "time-1.8.0.2"
-      "transformers-0.5.2.0"
-      "unix-2.7.2.2"
-      "xhtml-3000.2.2"
-    ];
-
   };
 
   meta = {
diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 522ad32e69f4..43464b932f15 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -208,6 +208,45 @@ stdenv.mkDerivation (rec {
 
     # Our Cabal compiler name
     haskellCompilerName = "ghc-8.4.3";
+
+    # Libraries included in this Haskell compiler
+    libraries = [
+      "rts"
+
+      "Cabal-2.3.0.0"
+      "array-0.5.2.0"
+      "base-4.12.0.0"
+      "binary-0.8.5.1"
+      "bytestring-0.10.8.2"
+      "containers-0.6.0.1"
+      "deepseq-1.4.4.0"
+      "directory-1.3.2.3"
+      "filepath-1.4.2"
+      "ghc-8.6.0.20180627"
+      "ghc-boot-8.6.0.20180627"
+      "ghc-boot-th-8.6.0.20180627"
+      "ghc-compact-0.1.0.0"
+      "ghc-heap-8.6.0.20180627"
+      "ghc-prim-0.5.3"
+      "ghci-8.6.0.20180627"
+      "haskeline-0.7.4.2"
+      "hpc-0.6.0.3"
+      "integer-gmp-1.0.2.0"
+      "libiserv-8.6.1"
+      "mtl-2.2.2"
+      "parsec-3.1.13.0.0.0.0.0"
+      "pretty-1.1.3.6"
+      "process-1.6.3.0"
+      "stm-2.5.0.0"
+      "template-haskell-2.14.0.0"
+      "terminfo-0.4.1.1"
+      "text-1.2.3.0"
+      "time-1.8.0.2"
+      "transformers-0.5.5.0"
+      "unix-2.8.0.0"
+      "xhtml-3000.2.2"
+    ];
+
   };
 
   meta = {
