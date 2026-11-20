From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foundry: 1.8.6 -> 1.11.0
Date: Fri, 20 Nov 2026 13:16:43 +0000
Message-ID: <590855.patch.b969d2a3a6df@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855/commits/b969d2a3a6df6f011995f72e07260dbd020b49c4
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tempo-chainspec's build script reads two network identity files from the
tempo repository root, which cargo vendoring does not keep. Copy them from
the vendor staging checkout next to the vendored crates.

1.11.0 requires rustc 1.100, so build with rustPackages_1_100.

meta.changelog pointed to a CHANGELOG.md that foundry does not have; use the
release page instead.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fo/foundry/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 37b83d4bde2a..be152763376c 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -9,15 +9,15 @@
   perl,
   pkg-config,
   rust-jemalloc-sys,
-  rustPlatform,
+  rustPackages_1_100,
   sqlite,
   versionCheckHook,
   zstd,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "foundry";
-  version = "1.8.6";
+  version = "1.11.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "foundry-rs";
     repo = "foundry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BpyYQai8iR75wDKcKccuqhrwFxu/JChVxCTvpV2mYt8=";
+    hash = "sha256-p1+X5vkSpYruw+rZWcwDxaNlkbaf5HmNp43zOfR2OQc=";
   };
 
-  cargoHash = "sha256-2spjGbWSg1NpEgojA9tBeheqrYwlYMfablZfo9pAG/E=";
+  cargoHash = "sha256-djooREC0cLtzEs5THAZ6WL9T4c9LyAtt5T7/P26bT0E=";
+
+  # tempo-chainspec's build script searches its parent folders for these files, but vendoring drops them
+  postPatch = ''
+    cp ${finalAttrs.cargoDeps.vendorStaging}/git/*/{mainnet,testnet}-network-identity.json "$cargoDepsCopy"/
+  '';
 
   nativeBuildInputs = [
     # `sha3-asm`'s build script runs cryptogams perl scripts to generate
@@ -78,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/foundry-rs/foundry";
     description = "Portable, modular toolkit for Ethereum application development written in Rust";
-    changelog = "https://github.com/foundry-rs/foundry/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/foundry-rs/foundry/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
