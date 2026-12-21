From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: 1.19.2 -> 1.20.0
Date: Mon, 21 Dec 2026 14:24:35 +0000
Message-ID: <605561.patch.44de2a76afc9@nixpkgs.nixlore.dev>
In-Reply-To: <605561@nixpkgs.nixlore.dev>
References: <605561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605561/commits/44de2a76afc95afef73e228a45e2f62f6bdf542a
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-for-CVE-2026-115905-cargoDeps.patch   | 152 ------------------
 .../gl/gleam/fix-for-CVE-2026-115905.patch    |  44 -----
 pkgs/by-name/gl/gleam/package.nix             |  27 ++--
 3 files changed, 15 insertions(+), 208 deletions(-)
 delete mode 100644 pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
 delete mode 100644 pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch

diff --git a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
deleted file mode 100644
index 8c2cece5a399..000000000000
--- a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
+++ /dev/null
@@ -1,152 +0,0 @@
-From d910d560242581cb47742ec6928e04f2a18a9fb6 Mon Sep 17 00:00:00 2001
-From: Jan Fooken <dev@janvhs.com>
-Date: Sat, 28 Nov 2026 13:37:49 +0100
-Subject: [PATCH] Update Cargo.lock file due to several security issues in the
- zip crate
-
-The zip crate prior to version 9.0.5 is affected by the following CVEs:
-  * CVE-2026-115905
-  * CVE-2026-115906
-  * CVE-2026-115907
-  * CVE-2026-115908
-  * CVE-2026-115909
-
-Versions prior to 9.1.0 are affected by the following relevant GitHub
-security advisories:
-  * GHSA-wjr6-mhvj-cjvm
-  * GHSA-gmfj-vffv-32pw
----
- Cargo.lock | 39 +++++++++++++++++++++++++++------------
- 1 file changed, 27 insertions(+), 12 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 6c172ab68..8b6f90eb6 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -738,6 +738,15 @@ version = "0.10.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "a6ef517f0926dd24a1582492c791b6a4818a4d94e789a334894aa15b0d12f55c"
- 
-+[[package]]
-+name = "constant_time_eq"
-+version = "0.6.2"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "144e7f1de087984240b7816d47f698b414979faa6f40839c5b86d6bd47db57b7"
-+dependencies = [
-+ "rustversion",
-+]
-+
- [[package]]
- name = "cookie-factory"
- version = "0.3.3"
-@@ -1536,7 +1545,7 @@ dependencies = [
-  "ignore",
-  "imbl",
-  "insta",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "lsp-server",
-  "opener",
-  "pretty_assertions",
-@@ -1548,7 +1557,7 @@ dependencies = [
-  "same-file",
-  "serde",
-  "serde_json",
-- "sha2 0.10.9",
-+ "sha2 0.11.0",
-  "strum",
-  "tar",
-  "tempfile",
-@@ -1591,7 +1600,7 @@ dependencies = [
-  "imbl",
-  "indexmap",
-  "insta",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "lsp-server",
-  "num-bigint 0.5.1",
-  "num-traits",
-@@ -1630,7 +1639,7 @@ dependencies = [
-  "camino",
-  "ecow",
-  "gleam-core",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "pretty-arena",
-  "pretty_assertions",
-  "src-span",
-@@ -1650,7 +1659,7 @@ dependencies = [
-  "hexpm",
-  "imbl",
-  "insta",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "lsp-server",
-  "num-bigint 0.5.1",
-  "serde",
-@@ -1673,7 +1682,7 @@ dependencies = [
-  "gleam-format",
-  "hexpm",
-  "imbl",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "serde",
-  "serde-wasm-bindgen",
-  "termcolor",
-@@ -4091,7 +4100,7 @@ dependencies = [
-  "gleam-core",
-  "imbl",
-  "insta",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "regex",
-  "test-helpers-rs",
-  "toml 1.1.4+spec-1.1.0",
-@@ -4105,7 +4114,7 @@ dependencies = [
-  "gleam-core",
-  "imbl",
-  "insta",
-- "itertools 0.13.0",
-+ "itertools 0.15.0",
-  "regex",
-  "test-helpers-rs",
-  "toml 1.1.4+spec-1.1.0",
-@@ -4457,9 +4466,9 @@ checksum = "6af6ae20167a9ece4bcb41af5b80f8a1f1df981f6391189ce00fd257af04126a"
- 
- [[package]]
- name = "typed-path"
--version = "0.12.3"
-+version = "0.13.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8e28f89b80c87b8fb0cf04ab448d5dd0dd0ade2f8891bae878de66a75a28600e"
-+checksum = "9ce898823d8cd0f028662d2f349694b1af0a5cc9be83f1d213a00d3147445e1e"
- 
- [[package]]
- name = "typenum"
-@@ -5098,15 +5107,21 @@ dependencies = [
- 
- [[package]]
- name = "zip"
--version = "8.6.0"
-+version = "9.9.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2d04a6b5381502aa6087c94c669499eb1602eb9c5e8198e534de571f7154809b"
-+checksum = "07db37dec4a7c468df4723fba4cadb4822d1d0f10dbea367100b6a6881b2a9c9"
- dependencies = [
-+ "constant_time_eq",
-  "crc32fast",
-  "flate2",
-+ "getrandom 0.4.3",
-  "indexmap",
-+ "libc",
-  "memchr",
-+ "nix",
-  "typed-path",
-+ "windows-sys 0.61.2",
-+ "zeroize",
-  "zopfli",
- ]
- 
--- 
-2.54.0
-
diff --git a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch
deleted file mode 100644
index e0550fb1a1b1..000000000000
--- a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From: Jan Fooken <jan.fooken@suse.com>
-Date: 2026-10-27 14:21:33 +0000
-Subject: Update zip crate due to several security issues
-References: bsc#1287931 GHSA-wjr6-mhvj-cjvm GHSA-gmfj-vffv-32pw
-Upstream: never
-
-The zip crate prior to version 9.0.5 is affected by the following CVEs:
-  * CVE-2026-115905
-  * CVE-2026-115906
-  * CVE-2026-115907
-  * CVE-2026-115908
-  * CVE-2026-115909
-
-Versions prior to 9.1.0 are affected by the following relevant GitHub
-security advisories:
-  * GHSA-wjr6-mhvj-cjvm
-  * GHSA-gmfj-vffv-32pw
-
-Index: gleam-1.17.0/compiler-cli/Cargo.toml
-===================================================================
---- gleam-1.17.0.orig/compiler-cli/Cargo.toml
-+++ gleam-1.17.0/compiler-cli/Cargo.toml
-@@ -34,7 +34,7 @@ fslock = "0"
- # Provides a way to determine if two files are the same using filesystem node ids
- same-file = "1"
- # Creation of zip files
--zip = { version = "8", features = ["deflate"], default-features = false }
-+zip = { version = "9.1.0", features = ["deflate"], default-features = false }
- 
- async-trait.workspace = true
- base16.workspace = true
-Index: gleam-1.17.0/compiler-cli/src/fs.rs
-===================================================================
---- gleam-1.17.0.orig/compiler-cli/src/fs.rs
-+++ gleam-1.17.0/compiler-cli/src/fs.rs
-@@ -866,7 +866,7 @@ impl<W: Write + io::Seek> ZipArchive<W>
-         Ok(())
-     }
- 
--    fn options(&self) -> zip::write::FileOptions<'static, ()> {
-+    fn options(&self) -> zip::write::FileOptions<'static, 'static, ()> {
-         zip::write::SimpleFileOptions::default()
-     }
- }
diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 2eefe1450bad..b7f777a66ccc 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
-  rustPlatform,
+  # Commented out as a reminder to change back when applicable.
+  # rustPlatform,
+  rustPackages_1_100,
 
   fetchFromGitHub,
   git,
@@ -15,25 +17,22 @@
   writableTmpDirAsHomeHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+# Gleam `1.20.0` requires at least Rust version `1.100`.
+# At the time of release `rustPlatform` still uses `rustPackages_1_99`.
+# This can be reverted to just `rustPlatform` as soon as `rustPackages_1_100`
+# is the default. (Re-comment `rustPlatform` argument in that case.)
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
-  version = "1.19.2";
+  version = "1.20.0-rc1";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = "gleam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L7M1/nGDiB4D+yX1cjQ7mqNQ7YuC1BctLXEvnNjPz7A=";
+    hash = "sha256-94GKL60utd9qOctd/yq2/SpuZH4Onju0BU1z7AGFufw=";
   };
 
-  cargoPatches = [
-    # Upgrade the zip crate to at least version 9.1 due to several CVEs
-    ./fix-for-CVE-2026-115905.patch
-    # Upgrade the Cargo lock file, because of the Nix offline builds
-    ./fix-for-CVE-2026-115905-cargoDeps.patch
-  ];
-
-  cargoHash = "sha256-BPp86e7TAEZb8iEFmqewqDna3Xf3tcZooO9iTfQA9q0=";
+  cargoHash = "sha256-kdVEZM03rXF7bAznw44eGWFg7Quh/ViugTRh2+IWa/w=";
 
   nativeBuildInputs = [
     pkg-config
@@ -60,6 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # These tests make network requests
     "--skip=tests::output::echo_dict"
     "--skip=tests::escript_success_with_dependency"
+    "--skip=tests::gleam_docs_build"
+    "--skip=tests::publish_default_main"
+    "--skip=tests::gleam_run_and_test_inside_newly_created_project"
+    "--skip=tests::root_package_is_not_compiled_when_running_a_dependency_module"
     # checks files that would be gitignored, but we're not in a git repo
     "--skip=tests::all_files_have_copyright_notice"
   ];
