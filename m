From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: 8.2.3 -> 9.9.0
Date: Wed, 30 Dec 2026 21:53:32 +0000
Message-ID: <609587.patch.10c7d92d12bf@nixpkgs.nixlore.dev>
In-Reply-To: <609587@nixpkgs.nixlore.dev>
References: <609587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609587/commits/10c7d92d12bf240404a88b9cc7a061bbc5094b36
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force the use of clang during build, inspired by rusty-teams package.
---
 pkgs/by-name/li/lighthouse/package.nix | 52 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
index 7f94a6de5151..1529f030f8a5 100644
--- a/pkgs/by-name/li/lighthouse/package.nix
+++ b/pkgs/by-name/li/lighthouse/package.nix
@@ -1,4 +1,6 @@
 {
+  aws-lc,
+  clangStdenv,
   cmake,
   fetchFromGitHub,
   fetchurl,
@@ -11,14 +13,13 @@
   rustPlatform,
   rust-jemalloc-sys,
   sqlite,
-  stdenv,
   testers,
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
   pname = "lighthouse";
-  version = "8.2.3";
+  version = "9.9.0";
 
   # lighthouse/common/deposit_contract/build.rs, `TAG`
   depositContractSpecVersion = "0.12.1";
@@ -29,14 +30,16 @@ rustPlatform.buildRustPackage rec {
     owner = "sigp";
     repo = "lighthouse";
     tag = "v${version}";
-    hash = "sha256-eTPhi5nlzZ7QSoUuGiDea+0E7GOqLTs40OcX8zc0jkU=";
+    hash = "sha256-Y5zxc2qXBGgNlfqpXgbc65UmEV0qr24YNoicRM/Zrv8=";
   };
 
-  patches = [
-    ./use-system-sqlite.patch
-  ];
+  # favor sqlite from nixpkgs instead of a vendored variant in rusqlite
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail ', features = ["bundled"]' ""
+  '';
 
-  cargoHash = "sha256-msJMn0JGTvJg2czglJ20DJVC4K7Q0pwsQfAySOVE56I=";
+  cargoHash = "sha256-vvR99DR9Ac1cz5we//BjIJJiVt6wzRYc5xmRkXseVYs=";
 
   buildFeatures = [
     "gnosis"
@@ -50,11 +53,12 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    aws-lc
     rust-jemalloc-sys
     sqlite
     zstd
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  ++ lib.optionals (!clangStdenv.hostPlatform.isDarwin) [
     openssl
   ];
 
@@ -68,15 +72,26 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-aeTeHRT3QtxBRSNMCITIWmx89vGtox2OzSff8vZ+RYY=";
   };
 
-  env = {
-    LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${depositContractSpec}";
-    LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${testnetDepositContractSpec}";
+  env =
+    let
+      ccTarget = builtins.replaceStrings [ "-" ] [ "_" ] clangStdenv.hostPlatform.rust.rustcTarget;
+    in
+    {
+      LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${depositContractSpec}";
+      LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${testnetDepositContractSpec}";
 
-    OPENSSL_NO_VENDOR = true;
+      OPENSSL_NO_VENDOR = true;
 
-    # This is needed by the unit tests.
-    FORK_NAME = "capella";
-  };
+      # cc-rs transitive dependency from leveldb->leveldb-sys->cmake crates prefers target-qualified variables.
+      # https://github.com/rust-lang/cc-rs/blob/25fa77c122f3a955015f3293cd616e97bda94f1d/src/lib.rs#L4633
+      # This overrides cargoBuildHook's GCC defaults, otherwise we hit:
+      # `g++: error: unrecognized command-line option '-Wthread-safety'``
+      "CC_${ccTarget}" = "${clangStdenv.cc}/bin/cc";
+      "CXX_${ccTarget}" = "${clangStdenv.cc}/bin/c++";
+
+      # This is needed by the unit tests.
+      FORK_NAME = "capella";
+    };
 
   cargoBuildFlags = [
     "--package"
@@ -322,7 +337,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=move_validators::test::two_validators_move_one_where_one_is_a_duplicate"
     "--skip=move_validators::test::two_validators_move_one_with_identical_password_files"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
     "--skip=subnet_service::tests::attestation_service::test_subscribe_same_subnet_several_slots_apart"
     "--skip=subnet_service::tests::sync_committee_service::same_subscription_with_lower_until_epoch"
     "--skip=subnet_service::tests::sync_committee_service::subscribe_and_unsubscribe"
@@ -350,6 +365,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "lighthouse";
     # can't compile build script with host libraries
     broken =
-      stdenv.hostPlatform.isDarwin || !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
+      clangStdenv.hostPlatform.isDarwin
+      || !lib.systems.equals clangStdenv.buildPlatform clangStdenv.hostPlatform;
   };
 }
