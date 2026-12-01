From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 06:37:39 +0000
Message-ID: <595970.patch.949bb413f8c6@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970/commits/949bb413f8c6fb7b0fd509b1a9031fda9845ee39
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/hex/releases/tag/v3.9.1

Fixes for the 3.5.x series on Linux:
- link rune's assets directory in the vendored git crates, since
rune-text includes its fonts through `../../../rune/assets`
- add libxcb, libx11, libxcursor and libxi to LD_LIBRARY_PATH, as the
X11 window and the XWayland overlay load them with dlopen
- run the test suite one test at a time, as it shares global state

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/an/anomaly-hex/package.nix | 60 ++++++++++++++++++++++---
 pkgs/by-name/an/anomaly-hex/update.sh   | 10 -----
 2 files changed, 54 insertions(+), 16 deletions(-)
 delete mode 100755 pkgs/by-name/an/anomaly-hex/update.sh

diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
index dc1f7521cca1..327389e91718 100644
--- a/pkgs/by-name/an/anomaly-hex/package.nix
+++ b/pkgs/by-name/an/anomaly-hex/package.nix
@@ -37,11 +37,16 @@
   libxcursor,
   libxrandr,
   libxi,
+  writeShellScript,
+  nix,
+  common-updater-scripts,
+  nix-update-script,
+  _experimental-update-script-combinators,
 }:
 
 let
   pname = "anomaly-hex";
-  version = "3.4.0";
+  version = "3.9.1";
 
   alsaPlugins = symlinkJoin {
     name = "anomaly-hex-alsa-plugins";
@@ -51,6 +56,31 @@ let
     ];
   };
 
+  # nix-update builds src for the system it evaluates, and a Darwin fetchurl
+  # derivation cannot be built on a Linux builder. Prefetch the zip here and
+  # write its hash in directly.
+  updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      extraArgs = [
+        "--system"
+        "x86_64-linux"
+      ];
+    })
+    (writeShellScript "update-anomaly-hex-darwin" ''
+      set -euo pipefail
+      export PATH=${
+        lib.makeBinPath [
+          nix
+          common-updater-scripts
+        ]
+      }:$PATH
+      attr="''${UPDATE_NIX_ATTR_PATH:-anomaly-hex}"
+      version=$(nix-instantiate --system x86_64-linux --eval --strict -A "$attr.version" | tr -d '"')
+      hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/anomalyco/hex/releases/download/v$version/hex-$version-macos-arm64.zip")")
+      update-source-version "$attr" "$version" "$hash" --system=aarch64-darwin --ignore-same-version
+    '')
+  ];
+
   meta = {
     description = "Local-first voice dictation";
     homepage = "https://anoma.ly/hex/";
@@ -77,7 +107,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.zip";
-      hash = "sha256-GrAkLcO7ARyIVokDy/Hp0wMQhnpG9RaDCYU9b4tMplA=";
+      hash = "sha256-X/EhwUOHENhYMJBMzwxxALYHrL3KBychZuYjX/JQ4nc=";
     };
 
     nativeBuildInputs = [
@@ -102,7 +132,7 @@ let
       runHook postInstall
     '';
 
-    passthru.updateScript = ./update.sh;
+    passthru = { inherit updateScript; };
 
     meta = meta // {
       description = "Local-first voice dictation (prebuilt macOS app)";
@@ -119,10 +149,10 @@ let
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
@@ -159,6 +189,19 @@ let
 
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
@@ -197,6 +240,11 @@ let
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
@@ -204,7 +252,7 @@ let
         --set ALSA_PLUGIN_DIR ${alsaPlugins}
     '';
 
-    passthru.updateScript = ./update.sh;
+    passthru = { inherit updateScript; };
 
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
