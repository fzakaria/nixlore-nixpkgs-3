From: "Leon Isenberg" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustPackage: introduce --no-merge-sources
Date: Fri, 12 Oct 2018 15:03:44 +0000
Message-ID: <48274.patch.170b18f38109@nixpkgs.nixlore.dev>
In-Reply-To: <48274@nixpkgs.nixlore.dev>
References: <48274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274/commits/170b18f3810913315003a7195c897b2947006b5e
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give the option to use cargo-vendor with the flag --no-merge-sources
within the buildRustPackage infrastructure.
---
 pkgs/build-support/rust/default.nix    |  2 ++
 pkgs/build-support/rust/fetchcargo.nix | 10 ++++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 1d5de052f893..f5e5a9925ee9 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -17,6 +17,7 @@ in
 , cargoBuildFlags ? []
 
 , cargoVendorDir ? null
+, cargoVendorNoMergeSources ? false
 , ... } @ args:
 
 assert cargoVendorDir == null -> cargoSha256 != "unset";
@@ -27,6 +28,7 @@ let
         inherit name src srcs sourceRoot cargoUpdateHook;
         patches = cargoPatches;
         sha256 = cargoSha256;
+        flagNoMergeSources = cargoVendorNoMergeSources;
       }
     else null;
 
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 9e77f8817b24..087357210f45 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -17,7 +17,8 @@ let cargo-vendor-normalise = stdenv.mkDerivation {
   preferLocalBuild = true;
 };
 in
-{ name ? "cargo-deps", src, srcs, patches, sourceRoot, sha256, cargoUpdateHook ? "" }:
+{ name ? "cargo-deps", src, srcs, patches, sourceRoot, sha256, cargoUpdateHook ? ""
+, flagNoMergeSources ? false }:
 stdenv.mkDerivation {
   name = "${name}-vendor";
   nativeBuildInputs = [ cacert cargo-vendor git cargo-vendor-normalise rust.cargo ];
@@ -42,7 +43,12 @@ stdenv.mkDerivation {
     ${cargoUpdateHook}
 
     mkdir -p $out
-    cargo vendor $out | cargo-vendor-normalise > config
+    ${if flagNoMergeSources
+      then ''
+        cargo vendor --no-merge-sources $out > config
+        substituteInPlace config --replace "$out" "@vendor@"
+      ''
+      else "cargo vendor $out | cargo-vendor-normalise > config"}
     # fetchcargo used to never keep the config output by cargo vendor
     # and instead hardcode the config in ./fetchcargo-default-config.toml.
     # This broke on packages needing git dependencies, so now we keep the config.
