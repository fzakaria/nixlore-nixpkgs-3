From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kdePackages.qtutilities: fix Qt Quick Controls style module name
Date: Sun, 13 Dec 2026 15:10:08 +0000
Message-ID: <601889.patch.a8721caf363e@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889/commits/a8721caf363ee145802e5de188ed5e5e2ff37ebd
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213151008.aqmOX9eOdeD_JaAhJMpHp4NKZctkF1vhWAIlt7uPEj4@z>

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/libraries/qtutilities/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
index 01fb29c713fd..59811d7e20b0 100644
--- a/pkgs/development/libraries/qtutilities/default.nix
+++ b/pkgs/development/libraries/qtutilities/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   qttools,
   cpp-utilities,
@@ -19,6 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zxBHqiApYz+HqO8lumdKAlHP0lfBV6oqX0LddwDpbVc=";
   };
 
+  patches = [
+    # Qt's CMake module for the Qt Quick Controls "macOS" style is called
+    # QuickControls2Macos, not QuickControls2macOS, see
+    # https://github.com/Martchus/qtutilities/pull/18
+    (fetchpatch {
+      name = "fix-quick-controls-style-module-name.patch";
+      url = "https://github.com/Martchus/qtutilities/commit/4ab34adf6d8ab95cce2c49bf4ee3478eb9981fae.diff";
+      hash = "sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     qttools
