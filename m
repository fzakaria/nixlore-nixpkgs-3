From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform: use `cargo vendor` config output
Date: Fri, 19 Jan 2018 05:26:46 +0000
Message-ID: <34034.patch.89ff8051f8dc@nixpkgs.nixlore.dev>
In-Reply-To: <34034@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034/commits/89ff8051f8dcf070471ff9191815e7c711eb8c27
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building packages with git (and potentially other non-crates.io) dependencies.
---
 pkgs/build-support/rust/default.nix         | 9 +--------
 pkgs/build-support/rust/fetchcargo.nix      | 5 ++---
 pkgs/development/compilers/rust/default.nix | 2 +-
 3 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index d720532e1479..ba7e0d9a54c7 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -48,14 +48,7 @@ in stdenv.mkDerivation (args // {
     chmod -R +w "$cargoDepsCopy"
 
     mkdir .cargo
-    cat >.cargo/config <<-EOF
-      [source.crates-io]
-      registry = 'https://github.com/rust-lang/crates.io-index'
-      replace-with = 'vendored-sources'
-
-      [source.vendored-sources]
-      directory = '$(pwd)/$cargoDepsCopy'
-    EOF
+    substitute "$cargoDeps/config" .cargo/config --subst-var-by out "$cargoDeps"
 
     unset cargoDepsCopy
 
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 19cffcd9c14e..38ed99da8ad0 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -21,9 +21,8 @@ stdenv.mkDerivation {
 
     export CARGO_HOME=$(mktemp -d cargo-home.XXX)
 
-    cargo vendor
-
-    cp -ar vendor $out
+    mkdir -p "$out"
+    cargo vendor "$out/sources" | sed "s|$out|@out@|g" > "$out/config"
   '';
 
   outputHashAlgo = "sha256";
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index b5550a96a835..e6a04591131f 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -32,7 +32,7 @@ rec {
   cargo = callPackage ./cargo.nix rec {
     version = "0.23.0";
     srcSha = "14b2n1msxma19ydchj54hd7f2zdsr524fg133dkmdn7j65f1x6aj";
-    cargoSha256 = "1sj59z0w172qvjwg1ma5fr5am9dgw27086xwdnrvlrk4hffcr7y7";
+    cargoSha256 = "0m0dvm2zpr0ca8nqxy4aqfz4gq8bljqzl5wic897ggp5gjjn1iab";
 
     inherit rustc; # the rustc that will be wrapped by cargo
     inherit rustPlatform; # used to build cargo
