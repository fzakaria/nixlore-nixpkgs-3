From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kdePackages.qtutilities: fix Qt Quick Controls style module name
Date: Tue, 15 Dec 2026 13:06:01 +0000
Message-ID: <602766.patch.ba2256f037f3@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766/commits/ba2256f037f3384f6b2d38f5a9e9a99f052fba1d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130601.9IMxg0bwkr_C2Jwr3npKYfEwuSjj9qZb3vBDW4x85J8@z>

Assisted-by: Claude Code (Claude Opus 5)
(cherry picked from commit a8721caf363ee145802e5de188ed5e5e2ff37ebd)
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
