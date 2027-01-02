From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nushell: 0.116.1 -> 0.117.0
Date: Sat, 02 Jan 2027 07:12:49 +0000
Message-ID: <610466.patch.d163b3912df8@nixpkgs.nixlore.dev>
In-Reply-To: <610466@nixpkgs.nixlore.dev>
References: <610466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610466/commits/d163b3912df850f7bbd7d2bb0b93fa3e667b854c
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25adf45fc07bc27e2e87b572f90bdc7b91ad2f69)
---
 pkgs/by-name/nu/nushell/package.nix           | 17 +-----
 .../nu/nushell/plugins/formats/package.nix    |  1 -
 .../nu/nushell/plugins/gstat/package.nix      |  1 -
 .../nu/nushell/plugins/polars/package.nix     |  1 -
 .../nu/nushell/plugins/query/package.nix      |  1 -
 .../nushell/version-check-system-roots.patch  | 55 -------------------
 6 files changed, 3 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/version-check-system-roots.patch

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 79aeaa9b0c92..a3b25a783241 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -26,27 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.116.1";
+  version = "0.117.0";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-b62ICCP7Li88obcju4xBNVw7D+6TtRURrOUvzqcjHis=";
+    hash = "sha256-+lA9T0Wa/K50qCfyGFdNlEmCZWCeBk8KcxIvDCKk2no=";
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
+  cargoHash = "sha256-0t1ubpyPiXucUlJ+Nwu2u3LZ15GtX6mF2kMy9HkbClw=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index 6c94fb13c5f3..ba0bccc57d16 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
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
 
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 9e1cdabd561d..bbb08c5ea6df 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (nushell)
     version
     src
-    cargoPatches
     cargoHash
     ;
 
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
