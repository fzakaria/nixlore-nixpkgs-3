From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anomaly-hex: 3.4.0 -> 3.9.1
Date: Wed, 23 Dec 2026 22:01:49 +0000
Message-ID: <606667.patch.4ab6f7e88e4a@nixpkgs.nixlore.dev>
In-Reply-To: <606667@nixpkgs.nixlore.dev>
References: <606667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606667/commits/4ab6f7e88e4ae482248ea4fc66af0838884fc13a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/hex/releases/tag/v3.9.1

- link rune and rune-render next to their vendored crates, as rune-text
  embeds fonts from ../../../rune/assets and rune-paint reads shaders
  from ../rune-render
- add libxcb, libx11, libxcursor and libxi to LD_LIBRARY_PATH, as the
  X11 window and the XWayland overlay load them with dlopen
- run the test suite one test at a time, as it shares global state
- skip a_malformed_request_is_invalid, which races a connection reset
- replace update.sh with nix-update-script, so the darwin zip can be
  prefetched from Linux

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
(cherry picked from commit f38aea8288922b422a7e2226b4fe06207751d0b6)
---
 pkgs/by-name/an/anomaly-hex/package.nix | 42 +++++++++++++++++++++----
 pkgs/by-name/an/anomaly-hex/update.sh   | 10 ------
 2 files changed, 36 insertions(+), 16 deletions(-)
 delete mode 100755 pkgs/by-name/an/anomaly-hex/update.sh

diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
index dc1f7521cca1..c19cb889817d 100644
--- a/pkgs/by-name/an/anomaly-hex/package.nix
+++ b/pkgs/by-name/an/anomaly-hex/package.nix
@@ -37,11 +37,12 @@
   libxcursor,
   libxrandr,
   libxi,
+  nix-update-script,
 }:
 
 let
   pname = "anomaly-hex";
-  version = "3.4.0";
+  version = "3.9.1";
 
   alsaPlugins = symlinkJoin {
     name = "anomaly-hex-alsa-plugins";
@@ -51,6 +52,17 @@ let
     ];
   };
 
+  # Run from Linux. The darwin subpackage is evaluated for the same system, so
+  # nix-update can prefetch its zip without a Darwin builder.
+  updateScript = nix-update-script {
+    extraArgs = [
+      "--system"
+      "x86_64-linux"
+      "--subpackage"
+      "darwin"
+    ];
+  };
+
   meta = {
     description = "Local-first voice dictation";
     homepage = "https://anoma.ly/hex/";
@@ -77,7 +89,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.zip";
-      hash = "sha256-GrAkLcO7ARyIVokDy/Hp0wMQhnpG9RaDCYU9b4tMplA=";
+      hash = "sha256-X/EhwUOHENhYMJBMzwxxALYHrL3KBychZuYjX/JQ4nc=";
     };
 
     nativeBuildInputs = [
@@ -102,7 +114,7 @@ let
       runHook postInstall
     '';
 
-    passthru.updateScript = ./update.sh;
+    passthru = { inherit updateScript; };
 
     meta = meta // {
       description = "Local-first voice dictation (prebuilt macOS app)";
@@ -119,10 +131,10 @@ let
       owner = "anomalyco";
       repo = "hex";
       tag = "v${version}";
-      hash = "sha256-SF0ZHokSzko63aoa3VvFtLhsQBg5XqZoqaG3TjMdqdw=";
+      hash = "sha256-/ft91arVLUUlNCcN6pXO+CSjQE9Va6NkVre3MqVfjww=";
     };
 
-    cargoHash = "sha256-KoWOxFIrf0JlgPJoRkAH/zACMvzpkZtjRmu3UmHwAuo=";
+    cargoHash = "sha256-G86V+27QEFF0TYk8Lh0DcH95N8fd8hueXxyzYeWppRI=";
 
     nativeBuildInputs = [
       pkg-config
@@ -159,6 +171,19 @@ let
 
     dontUseCmakeConfigure = true;
 
+    # The test suite shares process-global state, so we run it one test at a time.
+    dontUseCargoParallelTests = true;
+
+    # Rune crates read files from sibling crates of a rune checkout: rune-text
+    # embeds fonts from ../../../rune/assets and rune-paint's build script reads
+    # shaders from ../rune-render. In the vendored tree these crates are named
+    # <crate>-<version>, so add unversioned symlinks next to them.
+    postPatch = ''
+      for dir in "$cargoDepsCopy"/source-git-*/{rune,rune-render}-0.0.1; do
+        ln -sfn "$(basename "$dir")" "''${dir%-0.0.1}"
+      done
+    '';
+
     env = {
       OPENSSL_NO_VENDOR = "1";
       BLA_VENDOR = "OpenBLAS";
@@ -197,6 +222,11 @@ let
             wayland
             libxkbcommon
             fontconfig
+            # Loaded with dlopen by the X11 window and its XWayland overlay
+            libxcb
+            libx11
+            libxcursor
+            libxi
             pipewire
             libva
           ]
@@ -204,7 +234,7 @@ let
         --set ALSA_PLUGIN_DIR ${alsaPlugins}
     '';
 
-    passthru.updateScript = ./update.sh;
+    passthru = { inherit updateScript darwin; };
 
     inherit meta;
   };
diff --git a/pkgs/by-name/an/anomaly-hex/update.sh b/pkgs/by-name/an/anomaly-hex/update.sh
deleted file mode 100755
index 82ef2a1cae8d..000000000000
--- a/pkgs/by-name/an/anomaly-hex/update.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p bash nix-update
-
-set -euo pipefail
-
-# Linux: version, source hash and cargoHash
-nix-update --system x86_64-linux anomaly-hex
-
-# Darwin: refresh the prebuilt zip hash for the version set above
-nix-update --system aarch64-darwin --version=skip --src-only anomaly-hex
