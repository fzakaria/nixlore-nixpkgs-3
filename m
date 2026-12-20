From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustls-ffi: use buildRustPackage, add cacert for tests
Date: Sun, 20 Dec 2026 21:14:56 +0000
Message-ID: <605217.patch.7d87bd67a78f@nixpkgs.nixlore.dev>
In-Reply-To: <605217@nixpkgs.nixlore.dev>
References: <605217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605217/commits/7d87bd67a78f92c7bbeb56a8c25a9c7d31f0bd16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea134ec73d13fcc475cd2729329e807ba750b441)
---
 pkgs/by-name/ru/rustls-ffi/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index 6aca1ffc5085..5bf90b2d012f 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -2,19 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cargo,
   rustPlatform,
   cargo-c,
   validatePkgConfig,
   buildPackages,
   aws-lc,
+  cacert,
   libiconv,
   curl,
   apacheHttpd,
   testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-ffi";
   version = "0.15.7";
 
@@ -25,10 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HwcK6av6LKZ34QK41izBXGrGS3p5E819yw4TUuqdHEo=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-kzAvxC1YAlzXJD0ku99ASJ7wbBJ3dI/d8h7VIT+vBSo=";
-  };
+  cargoHash = "sha256-kzAvxC1YAlzXJD0ku99ASJ7wbBJ3dI/d8h7VIT+vBSo=";
 
   buildInputs = [
     aws-lc
@@ -39,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    cargo
-    rustPlatform.cargoSetupHook
     cargo-c
     validatePkgConfig
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   buildPhase = ''
     runHook preBuild
     ${buildPackages.rust.envVars.setEnv} cargo cbuild -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
@@ -57,12 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    ${buildPackages.rust.envVars.setEnv} cargo ctest -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
-
   passthru.tests = {
     curl = curl.override {
       opensslSupport = false;
