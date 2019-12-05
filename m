From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: Add support for setting test flags
Date: Thu, 05 Dec 2019 20:26:38 +0000
Message-ID: <75061.patch.7a90dd8b460b@nixpkgs.nixlore.dev>
In-Reply-To: <75061@nixpkgs.nixlore.dev>
References: <75061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75061/commits/7a90dd8b460b8d508a6d37d4caf6f7c77b2f0559
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 1d8e4448674e..0a33cfed8d76 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -16,6 +16,7 @@
 , # Set to true to verify if the cargo dependencies are up to date.
   # This will change the value of cargoSha256.
   verifyCargoDeps ? false
+, cargoTestFlags ? []
 , buildType ? "release"
 , meta ? {}
 , target ? null
@@ -48,6 +49,8 @@ let
 
   rustTarget = if target == null then rust.toRustTarget stdenv.hostPlatform else target;
 
+  testFlags = stdenv.lib.concatStringsSep " " cargoTestFlags;
+
   ccForBuild="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
   cxxForBuild="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
   ccForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
@@ -146,8 +149,8 @@ stdenv.mkDerivation (args // {
 
   checkPhase = args.checkPhase or ''
     runHook preCheck
-    echo "Running cargo cargo test -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
-    cargo test -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
+    echo "Running cargo cargo test ${testFlags} -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
+    cargo test ${testFlags} -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
     runHook postCheck
   '';
 
