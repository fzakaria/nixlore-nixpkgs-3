From: "Sha1rholder" <main@sha1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.116.1 -> 0.118.0
Date: Sat, 02 Jan 2027 07:12:49 +0000
Message-ID: <610466.patch.6bf7fc098a22@nixpkgs.nixlore.dev>
In-Reply-To: <610466@nixpkgs.nixlore.dev>
References: <610466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610466/commits/6bf7fc098a2236b8645b9266e232259cc61ad98d
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.nushell.sh/blog/2026-12-19-nushell_v0_118_0.html
Assisted-by: google antigravity gemini-neon
---
 pkgs/by-name/nu/nushell/bump-webpki.patch     | 31 -----------
 pkgs/by-name/nu/nushell/package.nix           | 28 ++--------
 .../nu/nushell/plugins/formats/package.nix    |  3 -
 .../nu/nushell/plugins/gstat/package.nix      |  1 -
 .../plugin-engine-default-features.patch      | 13 -----
 .../nu/nushell/plugins/polars/package.nix     |  3 -
 .../nu/nushell/plugins/query/package.nix      |  1 -
 .../nushell/version-check-system-roots.patch  | 55 -------------------
 8 files changed, 4 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/bump-webpki.patch
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
 delete mode 100644 pkgs/by-name/nu/nushell/version-check-system-roots.patch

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
diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 79aeaa9b0c92..12aa7c0d0d79 100644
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
@@ -26,27 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.116.1";
+  version = "0.118.0";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-b62ICCP7Li88obcju4xBNVw7D+6TtRURrOUvzqcjHis=";
+    hash = "sha256-DdOtEMsPtjeKjaywPPIncMerh2obOda1AKGTJFK92Kc=";
   };
 
-  patches = [
-    # `version check` used ureq's default webpki-roots store instead of the system store.
-    ./version-check-system-roots.patch
-  ];
-
-  cargoPatches = [
-    # webpki-roots 1.0.10 removes emSign ECC Root CA - G3.
-    # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
-    ./bump-webpki.patch
-  ];
-
-  cargoHash = "sha256-FBBC70/tk9/maqUgIg7BSHY2UuxHYD6CRlwW/wRMijk=";
+  cargoHash = "sha256-1qEJoOjA+OjSn6dMWnyIjbCkl91citQjCDz7XL4jvfY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -79,15 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index 6c94fb13c5f3..07e04d344465 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
@@ -25,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   meta = {
     description = "Formats plugin for Nushell";
     mainProgram = "nu_plugin_formats";
diff --git a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
index 8e04cb6f13f2..42d56425bf35 100644
--- a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
@@ -14,7 +14,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
diff --git a/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch b/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
deleted file mode 100644
index 7f57fa386376..000000000000
--- a/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/crates/nu-parser/Cargo.toml b/crates/nu-parser/Cargo.toml
-index c8bd13f3e0..d215f9887d 100644
---- a/crates/nu-parser/Cargo.toml
-+++ b/crates/nu-parser/Cargo.toml
-@@ -18,7 +18,7 @@
- [dependencies]
- nu-engine.workspace = true
- nu-path.workspace = true
--nu-plugin-engine = { workspace = true, optional = true }
-+nu-plugin-engine = { workspace = true, optional = true, default-features = true }
- nu-protocol.workspace = true
- nu-utils.workspace = true
- nu-experimental.workspace = true
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 9e1cdabd561d..d0053ee9c7c7 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
@@ -34,8 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
diff --git a/pkgs/by-name/nu/nushell/plugins/query/package.nix b/pkgs/by-name/nu/nushell/plugins/query/package.nix
index 7a9fe0d277f0..e2c97ae109f2 100644
--- a/pkgs/by-name/nu/nushell/plugins/query/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/query/package.nix
@@ -14,7 +14,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
diff --git a/pkgs/by-name/nu/nushell/version-check-system-roots.patch b/pkgs/by-name/nu/nushell/version-check-system-roots.patch
deleted file mode 100644
index e8d73c90deda..000000000000
--- a/pkgs/by-name/nu/nushell/version-check-system-roots.patch
+++ /dev/null
@@ -1,55 +0,0 @@
---- a/crates/nu-command/src/network/version_check.rs
-+++ b/crates/nu-command/src/network/version_check.rs
-@@ -2,10 +2,31 @@
- use serde::Deserialize;
- use update_informer::{
-     Check, Package, Registry, Result as UpdateResult,
--    http_client::{GenericHttpClient, HttpClient},
-+    http_client::{GenericHttpClient, HeaderMap, HttpClient},
-     registry,
- };
- 
-+struct NuHttpClient;
-+
-+impl HttpClient for NuHttpClient {
-+    fn get<T: serde::de::DeserializeOwned>(
-+        url: &str,
-+        timeout: std::time::Duration,
-+        headers: HeaderMap,
-+    ) -> UpdateResult<T> {
-+        let config = ureq::Agent::config_builder()
-+            .timeout_global(Some(timeout))
-+            .tls_config(super::tls::tls_config(false)?)
-+            .build();
-+        let agent: ureq::Agent = config.into();
-+        let mut req = agent.get(url);
-+        for (header, value) in headers {
-+            req = req.header(header, value);
-+        }
-+        Ok(req.call()?.body_mut().read_json()?)
-+    }
-+}
-+
- #[derive(Clone)]
- pub struct VersionCheck;
- 
-@@ -97,7 +118,8 @@
-         // Since this is run on demand, there isn't really a need to cache the check.
-         let informer =
-             update_informer::new(NuShellNightly, nightly_pkg_name, current_version.clone())
--                .interval(std::time::Duration::ZERO);
-+                .interval(std::time::Duration::ZERO)
-+                .http_client(NuHttpClient);
- 
-         if let Ok(Some(new_version)) = informer.check_version() {
-             rec.push("current", Value::test_bool(false));
-@@ -117,7 +139,8 @@
-         // is why we set the interval to std::time::Duration::ZERO.
-         let informer =
-             update_informer::new(registry::GitHub, normal_pkg_name, current_version.clone())
--                .interval(std::time::Duration::ZERO);
-+                .interval(std::time::Duration::ZERO)
-+                .http_client(NuHttpClient);
- 
-         if let Ok(Some(new_version)) = informer.check_version() {
-             rec.push("current", Value::test_bool(false));
