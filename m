From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushellPlugins.{formats, polars}: remove upstreamed patches
Date: Sat, 02 Jan 2027 07:12:50 +0000
Message-ID: <610466.patch.5387528f07aa@nixpkgs.nixlore.dev>
In-Reply-To: <610466@nixpkgs.nixlore.dev>
References: <610466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610466/commits/5387528f07aaafdf87d1991da049e40ce7174690
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eaa98d9fd356fd12ef391964889cc3f452d144f)
---
 pkgs/by-name/nu/nushell/plugins/formats/package.nix |  2 --
 .../plugins/plugin-engine-default-features.patch    | 13 -------------
 pkgs/by-name/nu/nushell/plugins/polars/package.nix  |  2 --
 3 files changed, 17 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch

diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index ba0bccc57d16..07e04d344465 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   meta = {
     description = "Formats plugin for Nushell";
     mainProgram = "nu_plugin_formats";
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
index bbb08c5ea6df..d0053ee9c7c7 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -33,8 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
