From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: Provide unpacked source tree derivation for use in tools
Date: Sat, 01 Jul 2017 23:21:05 +0000
Message-ID: <27026.patch.0d860e52699b@nixpkgs.nixlore.dev>
In-Reply-To: <27026@nixpkgs.nixlore.dev>
References: <27026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27026/commits/0d860e52699bd69f0a639cd8d0c9e6ab67c121bd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Racer doesn't function when RUST_SRC_PATH points to the source tarball.
---
 pkgs/development/compilers/rust/rustc.nix      | 15 ++++++++++++++-
 pkgs/development/tools/rust/racer/default.nix  |  4 ++--
 pkgs/development/tools/rust/racerd/default.nix |  2 +-
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 717c0092c946..0eea1585cbae 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -56,7 +56,20 @@ stdenv.mkDerivation {
 
   patches = patches ++ targetPatches;
 
-  passthru.target = target;
+  passthru = {
+    unpackedSrc = stdenv.mkDerivation {
+      name = "rust-src-${version}";
+      inherit src;
+      configurePhase = ":";
+      buildPhase = ":";
+      installPhase = ''
+        mkdir -p $out
+        cp -r . $out/
+      '';
+      fixupPhase = ":";
+    };
+    target = target;
+  };
 
   postPatch = ''
     # Fix dynamic linking against llvm
diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
index d1cb4a8cd2e1..0b23a90c7d78 100644
--- a/pkgs/development/tools/rust/racer/default.nix
+++ b/pkgs/development/tools/rust/racer/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ makeWrapper ];
 
   preCheck = ''
-    export RUST_SRC_PATH="${rustPlatform.rust.rustc.src}/src"
+    export RUST_SRC_PATH="${rustPlatform.rust.rustc.unpackedSrc}/src"
   '';
 
   doCheck = true;
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   installPhase = ''
     mkdir -p $out/bin
     cp -p target/release/racer $out/bin/
-    wrapProgram $out/bin/racer --set RUST_SRC_PATH "${rustPlatform.rust.rustc.src}/src"
+    wrapProgram $out/bin/racer --set RUST_SRC_PATH "${rustPlatform.rust.rustc.unpackedSrc}/src"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/rust/racerd/default.nix b/pkgs/development/tools/rust/racerd/default.nix
index 7aaa62fef590..580097d33546 100644
--- a/pkgs/development/tools/rust/racerd/default.nix
+++ b/pkgs/development/tools/rust/racerd/default.nix
@@ -18,7 +18,7 @@ buildRustPackage rec {
 
   buildInputs = [ makeWrapper ];
 
-  RUST_SRC_PATH = ''${rustPlatform.rust.rustc.src}/src'';
+  RUST_SRC_PATH = ''${rustPlatform.rust.rustc.unpackedSrc}/src'';
 
   installPhase = ''
     mkdir -p $out/bin
