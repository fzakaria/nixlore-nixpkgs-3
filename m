From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unsure: Use standard packaging
Date: Mon, 21 Dec 2026 23:11:43 +0000
Message-ID: <605756.patch.3db93f214819@nixpkgs.nixlore.dev>
In-Reply-To: <605756@nixpkgs.nixlore.dev>
References: <605756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605756/commits/3db93f214819f36582b3272e933007ef48dcf7b8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project now uses tags for releases.
---
 pkgs/by-name/un/unsure/package.nix | 26 +++++++++++---------------
 pkgs/by-name/un/unsure/update.sh   | 26 --------------------------
 2 files changed, 11 insertions(+), 41 deletions(-)
 delete mode 100755 pkgs/by-name/un/unsure/update.sh

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index 48d16a4af9eb..9bc00b3698f9 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -2,21 +2,10 @@
   buildDartApplication,
   fetchFromGitHub,
   lib,
+  nix-update-script,
 }:
 
 buildDartApplication (finalAttrs: {
-  pname = "unsure";
-  version = "0.5.0-unstable-2026-11-12";
-
-  src = fetchFromGitHub {
-    owner = "filiph";
-    repo = "unsure";
-    rev = "9e2da5ef67fd084891e1962185643064e4ca0f8b";
-    hash = "sha256-gDzNaYFvulK2Fdz86SWYMxFvD+edHK1MJosFvtVkeNE=";
-  };
-
-  pubspecLock = lib.importJSON ./pubspec.lock.json;
-
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
@@ -25,9 +14,6 @@ buildDartApplication (finalAttrs: {
 
     runHook postInstallCheck
   '';
-
-  passthru.updateScript = ./update.sh;
-
   meta = {
     changelog = "https://github.com/filiph/unsure/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Calculate with numbers you’re not sure about";
@@ -40,4 +26,14 @@ buildDartApplication (finalAttrs: {
       lib.maintainers.rksm
     ];
   };
+  passthru.updateScript = nix-update-script { };
+  pname = "unsure";
+  pubspecLock = lib.importJSON ./pubspec.lock.json;
+  src = fetchFromGitHub {
+    hash = "sha256-gDzNaYFvulK2Fdz86SWYMxFvD+edHK1MJosFvtVkeNE=";
+    owner = "filiph";
+    repo = "unsure";
+    rev = "9e2da5ef67fd084891e1962185643064e4ca0f8b";
+  };
+  version = "0.5.0-unstable-2026-11-12";
 })
diff --git a/pkgs/by-name/un/unsure/update.sh b/pkgs/by-name/un/unsure/update.sh
deleted file mode 100755
index bab31e068adf..000000000000
--- a/pkgs/by-name/un/unsure/update.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts dart jq nix-update yq
-
-set -o errexit -o nounset -o pipefail
-
-# TODO: Expand to get new version automatically once implemented upstream
-
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
-
-# Create new pubspec.lock.json
-cleanup() {
-    rm --force --recursive "${tmpdir}"
-}
-trap cleanup EXIT
-tmpdir="$(mktemp -d)"
-
-src="$(nix-build --no-link --attr unsure.src)"
-cp "${src}"/pubspec.* "${tmpdir}"
-
-if ! [[ -f pubspec.lock ]]; then
-    dart pub --directory="${tmpdir}" update
-fi
-
-yq . "${tmpdir}/pubspec.lock" >"${package_dir}/pubspec.lock.json"
-
-nix-update --version=branch unsure
