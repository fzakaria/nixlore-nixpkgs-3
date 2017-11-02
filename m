From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] Carnix 0.4.5 + dependencies on sqlite and pkgconfig
Date: Thu, 02 Nov 2017 20:08:06 +0000
Message-ID: <31150.patch.b4c5585d92dc@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/b4c5585d92dce9fc2aabf728e9758709cf2e8909
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/carnix.nix | 9 +++++----
 pkgs/top-level/all-packages.nix    | 2 +-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 41e0c14b2062..2055145b6b24 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -53,10 +53,10 @@ let release = true;
       sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
       inherit dependencies buildDependencies features release verbose;
     };
-    carnix_0_4_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    carnix_0_4_5_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "carnix";
-      version = "0.4.4";
-      sha256 = "0p68sgslqqrk6lwzl9c5s89i1mcsm6m8489r1li39a3iqm77mvmx";
+      version = "0.4.5";
+      sha256 = "1j1d9rhgiajb92myg7asbdpz7w6hkjs6zwbphiv40x47g8ff9akn";
       inherit dependencies buildDependencies features release verbose;
     };
     cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -145,6 +145,7 @@ let release = true;
       crateName = "libsqlite3-sys";
       version = "0.8.1";
       sha256 = "131bjlxzni2aw3048p7sj8cs3v0jpkb3fxdpc5i7ndyhvpz3gdza";
+      buildInputs = [ pkgs.sqlite pkgs.pkgconfig ];
       build = "build.rs";
       inherit dependencies buildDependencies features release verbose;
     };
@@ -401,7 +402,7 @@ rec {
   bitflags_0_9_1 = bitflags_0_9_1_ {
     features = [ "example_generated" ];
   };
-  carnix_0_4_4 = carnix_0_4_4_ {
+  carnix_0_4_5 = carnix_0_4_5_ {
     dependencies = [ clap_2_27_1 env_logger_0_4_3 error_chain_0_11_0 log_0_3_8 nom_3_2_1 regex_0_2_2 rusqlite_0_12_0 serde_1_0_19 serde_derive_1_0_19 serde_json_1_0_5 tempdir_0_3_5 toml_0_4_5 ];
   };
   cc_1_0_3 = cc_1_0_3_ {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8616687510c9..9ea9c5a276ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6219,7 +6219,7 @@ with pkgs;
 
   buildRustCrate = callPackage ../build-support/rust/rust-utils.nix { };
 
-  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_4;
+  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_5;
 
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
 
