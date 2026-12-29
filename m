From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.117.0 -> 0.118.0
Date: Tue, 29 Dec 2026 20:40:28 +0000
Message-ID: <609102.patch.ef065adfe2fe@nixpkgs.nixlore.dev>
In-Reply-To: <609102@nixpkgs.nixlore.dev>
References: <609102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609102/commits/ef065adfe2fe65c8942e84badebe82f6d05b125e
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/bump-webpki.patch | 31 -----------------------
 pkgs/by-name/nu/nushell/cargo-1.100.patch | 12 ---------
 pkgs/by-name/nu/nushell/package.nix       | 22 +++-------------
 3 files changed, 4 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/bump-webpki.patch
 delete mode 100644 pkgs/by-name/nu/nushell/cargo-1.100.patch

diff --git a/pkgs/by-name/nu/nushell/bump-webpki.patch b/pkgs/by-name/nu/nushell/bump-webpki.patch
deleted file mode 100644
index 7d6bfec979e3..000000000000
--- a/pkgs/by-name/nu/nushell/bump-webpki.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-    Updating crates.io index
-     Locking 2 packages to latest Rust 1.96.1 compatible versions
-    Updating rustls-webpki v0.103.15 -> v0.103.16
-    Updating webpki-roots v1.0.9 -> v1.0.10
-note: pass `--verbose` to see 298 unchanged dependencies behind latest
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -8247,9 +8247,9 @@
- 
- [[package]]
- name = "rustls-webpki"
--version = "0.103.15"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "aws-lc-rs",
-  "ring",
-@@ -10489,9 +10489,9 @@
- 
- [[package]]
- name = "webpki-roots"
--version = "1.0.9"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
diff --git a/pkgs/by-name/nu/nushell/cargo-1.100.patch b/pkgs/by-name/nu/nushell/cargo-1.100.patch
deleted file mode 100644
index 884371cbd04e..000000000000
--- a/pkgs/by-name/nu/nushell/cargo-1.100.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/crates/nu-test-support/build.rs b/crates/nu-test-support/build.rs
-index fb5711ea0..1b736e9c1 100644
---- a/crates/nu-test-support/build.rs
-+++ b/crates/nu-test-support/build.rs
-@@ -24,6 +24,7 @@ static TARGET_LIST: LazyLock<Vec<String>> = LazyLock::new(|| {
- fn extract_build_profile_and_target() {
-     let mut components = OUT_DIR.components().rev();
-     let _out = components.next().expect("has `out` dir");
-+    let _hash = components.next().expect("has hash dir");
-     let _crate = components.next().expect("has dir for crate");
-     let _build = components.next().expect("has `build` dir");
-     let profile = components.next().expect("has profile dir");
diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 8857bdff727b..12aa7c0d0d79 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -13,7 +13,7 @@
   libgit2,
   sqlite,
   withDefaultFeatures ? true,
-  additionalFeatures ? (p: p),
+  additionalFeatures ? p: p,
   nix-update-script,
   curlMinimal,
   versionCheckHook,
@@ -26,21 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.117.0";
+  version = "0.118.0";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-+lA9T0Wa/K50qCfyGFdNlEmCZWCeBk8KcxIvDCKk2no=";
+    hash = "sha256-DdOtEMsPtjeKjaywPPIncMerh2obOda1AKGTJFK92Kc=";
   };
 
-  patches = [
-    # https://github.com/nushell/nushell/issues/19862
-    ./cargo-1.100.patch
-  ];
-
-  cargoHash = "sha256-0t1ubpyPiXucUlJ+Nwu2u3LZ15GtX6mF2kMy9HkbClw=";
+  cargoHash = "sha256-1qEJoOjA+OjSn6dMWnyIjbCkl91citQjCDz7XL4jvfY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -73,15 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "repl::test_config_path::test_default_config_path"
         "repl::test_config_path::test_xdg_config_bad"
         "repl::test_config_path::test_xdg_config_empty"
-
-        # https://github.com/nushell/nushell/pull/18716 added `| table` to these cases;
-        # the Nix build sandbox has no PTY, so nu-table's width detection panics on 0x0 width.
-        # Known upstream issue: https://github.com/nushell/nushell/issues/15328
-        "eval::eval_rendered_matches::case_3_literal_range"
-        "eval::eval_rendered_matches::case_4_literal_list"
-        "eval::eval_rendered_matches::case_5_literal_record"
-        "eval::eval_rendered_matches::case_6_literal_table"
-        "eval::eval_rendered_matches::case_8_call_spread"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         "plugins::config::some"
