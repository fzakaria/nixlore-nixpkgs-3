From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neovim-unwrapped: use wasm parser modules for built-ins with `wasmSupport = true`
Date: Wed, 30 Dec 2026 15:54:05 +0000
Message-ID: <609483.patch.f2fc43c03f2d@nixpkgs.nixlore.dev>
In-Reply-To: <609483@nixpkgs.nixlore.dev>
References: <609483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609483/commits/f2fc43c03f2de6ea57cf52ec642ba605997ab3de
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests understandably expect this.

Still not fully passing, but it's progress.
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 41ff2121d5e1..040b462fc4bb 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgsCross,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -28,6 +29,11 @@ let
   treeSitterForNeovim = tree-sitter.override {
     inherit wasmSupport;
   };
+  treeSitterBuildGrammar =
+    if wasmSupport then
+      (pkgsCross.wasm32-wasip1.tree-sitter.override { inherit wasmSupport; }).buildGrammar
+    else
+      treeSitterForNeovim.buildGrammar;
 in
 
 stdenv.mkDerivation (
@@ -128,7 +134,7 @@ stdenv.mkDerivation (
       lib.mapAttrs
         (
           language: grammar:
-          tree-sitter.buildGrammar {
+          treeSitterBuildGrammar {
             inherit (grammar) src;
             version = "neovim-${finalAttrs.version}";
             language = grammar.language or language;
@@ -247,8 +253,8 @@ stdenv.mkDerivation (
     + lib.concatStrings (
       lib.mapAttrsToList (language: grammar: ''
         ln -sf \
-          ${grammar}/parser \
-          $out/lib/nvim/parser/${language}.so
+          ${grammar}/parser${if wasmSupport then ".wasm" else ""} \
+          $out/lib/nvim/parser/${language}.${if wasmSupport then "wasm" else "so"}
       '') finalAttrs.treesitter-parsers
     );
 
