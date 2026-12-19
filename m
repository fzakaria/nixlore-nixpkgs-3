From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zram-generator: use nix-update-script over custom script
Date: Sat, 19 Dec 2026 22:22:15 +0000
Message-ID: <604827.patch.44e499856e1d@nixpkgs.nixlore.dev>
In-Reply-To: <604827@nixpkgs.nixlore.dev>
References: <604827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604827/commits/44e499856e1d0dae0977224fad76227e6761f77d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update has the --generate-lockfile option which can update the
Cargo.lock file.
---
 pkgs/by-name/zr/zram-generator/package.nix |  7 +++++--
 pkgs/by-name/zr/zram-generator/update.sh   | 15 ---------------
 2 files changed, 5 insertions(+), 17 deletions(-)
 delete mode 100755 pkgs/by-name/zr/zram-generator/update.sh

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 32a77eedcf53..400616b71475 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -9,6 +9,7 @@
   systemdLibs,
   kmod,
   nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-aGBvvjGKZ5biruwmJ0ITakqPhTWs9hspRIE9QirqstA=";
   };
 
-  # RFE: Include Cargo.lock in sources
+  # Upstream does not include a Cargo.lock on purpose
   # https://github.com/systemd/zram-generator/issues/65
   cargoLock.lockFile = ./Cargo.lock;
 
@@ -67,7 +68,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests = {
       inherit (nixosTests) zram-generator;
     };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script {
+      extraArgs = [ "--generate-lockfile" ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/zr/zram-generator/update.sh b/pkgs/by-name/zr/zram-generator/update.sh
deleted file mode 100755
index eae3c3dce27d..000000000000
--- a/pkgs/by-name/zr/zram-generator/update.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p coreutils curl jq common-updater-scripts cargo
-# shellcheck shell=bash
-
-set -euo pipefail
-
-version=$(curl -s https://api.github.com/repos/systemd/zram-generator/tags | jq -r '.[0].name')
-update-source-version zram-generator "${version#v}"
-
-tmp=$(mktemp -d)
-trap 'rm -rf -- "${tmp}"' EXIT
-
-git clone --depth 1 --branch "${version}" https://github.com/systemd/zram-generator.git "${tmp}/zram-generator"
-cargo generate-lockfile --manifest-path "${tmp}/zram-generator/Cargo.toml"
-cp "${tmp}/zram-generator/Cargo.lock" "$(dirname "$0")/Cargo.lock"
