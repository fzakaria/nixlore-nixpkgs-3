From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] foundry: add update script
Date: Fri, 20 Nov 2026 13:16:44 +0000
Message-ID: <590855.patch.a38691bbcef2@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855/commits/a38691bbcef27214b4f49772ae8b6952105a2ffb
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo.lock pins the tempo revision whose network identity files are copied
into the vendored tempo-chainspec crate. nix-update does not know about them,
so update tempoRev and both hashes from the new sources, and fail the build if
tempoRev and Cargo.lock disagree.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fo/foundry/package.nix | 14 +++++++++++---
 pkgs/by-name/fo/foundry/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/fo/foundry/update.sh

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 909df980d8b4..6f355bd4f155 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   fetchurl,
   libusb1,
-  nix-update-script,
   perl,
   pkg-config,
   rust-jemalloc-sys,
@@ -34,14 +33,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Cargo vendoring drops the tempo repository root, where tempo-chainspec's build.rs looks for these files.
   postPatch =
     let
+      # Must match the tempo git rev in Cargo.lock.
+      tempoRev = "9634fed25ed0b19d7d7680c949a1706181a4086f";
       tempoIdentity =
         network: hash:
         fetchurl {
-          url = "https://raw.githubusercontent.com/tempoxyz/tempo/9634fed25ed0b19d7d7680c949a1706181a4086f/${network}-network-identity.json";
+          name = "${network}-network-identity-${tempoRev}.json";
+          url = "https://raw.githubusercontent.com/tempoxyz/tempo/${tempoRev}/${network}-network-identity.json";
           inherit hash;
         };
     in
     ''
+      if ! grep -q 'tempoxyz/tempo?rev=${tempoRev}#' Cargo.lock; then
+        echo "tempoRev does not match Cargo.lock, run the update script"
+        exit 1
+      fi
+
       for crate in "$cargoDepsCopy"/source-git-*/tempo-chainspec-*; do
         cp ${tempoIdentity "mainnet" "sha256-XZakmOuroaTfsx9N4yDDMjqktcqyCd7F9wW3HtxyWkU="} "$crate/mainnet-network-identity.json"
         cp ${tempoIdentity "testnet" "sha256-wIVvzfPgpguSaTZjnLnFfGGaLrJQdlE+aNVn35x2KpU="} "$crate/testnet-network-identity.json"
@@ -74,7 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/forge";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  # also updates tempoRev and the identity file hashes
+  passthru.updateScript = ./update.sh;
 
   env = {
     # The build script in `crates/common/build.rs` uses vergen to embed
diff --git a/pkgs/by-name/fo/foundry/update.sh b/pkgs/by-name/fo/foundry/update.sh
new file mode 100755
index 000000000000..1871b9910ce2
--- /dev/null
+++ b/pkgs/by-name/fo/foundry/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update nix gnugrep gnused
+
+set -euo pipefail
+
+attr=foundry
+file=pkgs/by-name/fo/foundry/package.nix
+
+nix-update "$attr" "$@"
+
+# tempo-chainspec needs the identity files of the tempo revision pinned in Cargo.lock
+src=$(nix-build --no-out-link -A "$attr.src")
+tempoRev=$(grep -m1 -oP 'tempoxyz/tempo\?rev=\K[0-9a-f]{40}' "$src/Cargo.lock")
+sed -i "s|tempoRev = \"[^\"]*\";|tempoRev = \"$tempoRev\";|" "$file"
+
+for network in mainnet testnet; do
+  url="https://raw.githubusercontent.com/tempoxyz/tempo/$tempoRev/$network-network-identity.json"
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
+  sed -i "s|tempoIdentity \"$network\" \"[^\"]*\"|tempoIdentity \"$network\" \"$hash\"|" "$file"
+done
