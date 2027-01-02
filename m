From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushell: 0.117.0 -> 0.118.0
Date: Sat, 02 Jan 2027 07:12:51 +0000
Message-ID: <610466.patch.926dc02ce025@nixpkgs.nixlore.dev>
In-Reply-To: <610466@nixpkgs.nixlore.dev>
References: <610466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610466/commits/926dc02ce0254f1cb9fc4eae555dda41a6d3f621
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef065adfe2fe65c8942e84badebe82f6d05b125e)
---
 pkgs/by-name/nu/nushell/bump-webpki.patch | 31 -----------------------
 pkgs/by-name/nu/nushell/package.nix       | 17 +++----------
 2 files changed, 4 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/bump-webpki.patch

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
index a3b25a783241..12aa7c0d0d79 100644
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
@@ -26,16 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
 
-  cargoHash = "sha256-0t1ubpyPiXucUlJ+Nwu2u3LZ15GtX6mF2kMy9HkbClw=";
+  cargoHash = "sha256-1qEJoOjA+OjSn6dMWnyIjbCkl91citQjCDz7XL4jvfY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -68,15 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
