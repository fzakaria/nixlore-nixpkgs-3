From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] foundry: 1.8.6 -> 1.10.0
Date: Fri, 20 Nov 2026 13:16:43 +0000
Message-ID: <590855.patch.dd04cdac3a29@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855/commits/dd04cdac3a29ca118fd14b6d88a4c75b983df274
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120131643.faBvnz_R9xelwgVGMHEfh-BXotBqF33dtsX67fCTbfM@z>

tempo-chainspec's build script reads two network identity files from the
tempo repository root, which cargo vendoring does not keep. Fetch them from
the pinned tempo revision and place them next to the vendored crate.

meta.changelog pointed to a CHANGELOG.md that foundry does not have; use the
release page instead.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fo/foundry/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 37b83d4bde2a..909df980d8b4 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -4,6 +4,7 @@
   aws-lc,
   darwin,
   fetchFromGitHub,
+  fetchurl,
   libusb1,
   nix-update-script,
   perl,
@@ -17,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "foundry";
-  version = "1.8.6";
+  version = "1.10.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +26,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "foundry-rs";
     repo = "foundry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BpyYQai8iR75wDKcKccuqhrwFxu/JChVxCTvpV2mYt8=";
+    hash = "sha256-9k+78ednqFo8/rdGDOWqS8Y+eZ/6kxFd5Ojit/pjeJM=";
   };
 
-  cargoHash = "sha256-2spjGbWSg1NpEgojA9tBeheqrYwlYMfablZfo9pAG/E=";
+  cargoHash = "sha256-LBhRrQ1N6ygZZ6hApX+WOtZmKypmO95fOThIo+tyZks=";
+
+  # Cargo vendoring drops the tempo repository root, where tempo-chainspec's build.rs looks for these files.
+  postPatch =
+    let
+      tempoIdentity =
+        network: hash:
+        fetchurl {
+          url = "https://raw.githubusercontent.com/tempoxyz/tempo/9634fed25ed0b19d7d7680c949a1706181a4086f/${network}-network-identity.json";
+          inherit hash;
+        };
+    in
+    ''
+      for crate in "$cargoDepsCopy"/source-git-*/tempo-chainspec-*; do
+        cp ${tempoIdentity "mainnet" "sha256-XZakmOuroaTfsx9N4yDDMjqktcqyCd7F9wW3HtxyWkU="} "$crate/mainnet-network-identity.json"
+        cp ${tempoIdentity "testnet" "sha256-wIVvzfPgpguSaTZjnLnFfGGaLrJQdlE+aNVn35x2KpU="} "$crate/testnet-network-identity.json"
+      done
+    '';
 
   nativeBuildInputs = [
     # `sha3-asm`'s build script runs cryptogams perl scripts to generate
@@ -78,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/foundry-rs/foundry";
     description = "Portable, modular toolkit for Ethereum application development written in Rust";
-    changelog = "https://github.com/foundry-rs/foundry/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/foundry-rs/foundry/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
