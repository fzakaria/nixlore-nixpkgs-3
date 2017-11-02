From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] Carnix 0.4.13
Date: Thu, 02 Nov 2017 20:08:29 +0000
Message-ID: <31150.patch.5555123381f6@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/5555123381f6148fed8c95e6f934b1cfdac30f61
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/carnix.nix | 8 ++++----
 pkgs/top-level/all-packages.nix    | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 0c825ce24707..e81cd821126e 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -53,11 +53,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0p4b3nr0s5nda2qmm7xdhnvh4lkqk3xd8l9ffmwbvqw137vx7mj1";
       inherit dependencies buildDependencies features;
     };
-    carnix_0_4_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    carnix_0_4_13_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "carnix";
-      version = "0.4.10";
+      version = "0.4.13";
       authors = [ "pe@pijul.org <pe@pijul.org>" ];
-      sha256 = "06zsvylwc21vrwgrr9lbg39kp5p71nil4vcwkk292j0wrm28s32z";
+      sha256 = "0zdlk1hyhhkmq80kkinn8h28nyrs16b3b15gdrbd63c560hpz3kl";
       inherit dependencies buildDependencies features;
     };
     cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -467,7 +467,7 @@ rec {
   bitflags_1_0_1 = bitflags_1_0_1_ {
     features = [ "example_generated" ];
   };
-  carnix_0_4_10 = carnix_0_4_10_ {
+  carnix_0_4_13 = carnix_0_4_13_ {
     dependencies = [ clap_2_28_0 env_logger_0_4_3 error_chain_0_11_0 itertools_0_7_3 log_0_3_8 nom_3_2_1 regex_0_2_2 rusqlite_0_13_0 serde_1_0_21 serde_derive_1_0_21 serde_json_1_0_6 tempdir_0_3_5 toml_0_4_5 ];
   };
   cc_1_0_3 = cc_1_0_3_ {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004710e4234f..ba8f3b5daea8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6219,7 +6219,7 @@ with pkgs;
 
   buildRustCrate = callPackage ../build-support/rust/rust-utils.nix { };
 
-  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_10;
+  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_13;
 
   defaultCrateOverrides = callPackage ../build-support/rust/defaultCrateOverrides.nix { };
 
