From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sqlite: add update script to handle docsrc
Date: Sat, 26 Dec 2026 15:36:09 +0000
Message-ID: <607677.patch.4982184f944a@nixpkgs.nixlore.dev>
In-Reply-To: <607677@nixpkgs.nixlore.dev>
References: <607677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607677/commits/4982184f944a474c05202b1a04eac71db9b36c38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9f475133c06c4846995f9c8be1028cceee1b420)
---
 pkgs/development/libraries/sqlite/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 9555657eedfd..662b6a6bc566 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -18,7 +18,8 @@
   # uses readline & ncurses for a better interactive experience if set to true
   interactive ? false,
 
-  gitUpdater,
+  writeShellScript,
+  common-updater-scripts,
   buildPackages,
 }:
 
@@ -204,12 +205,15 @@ stdenv.mkDerivation (finalAttrs: {
         ;
     };
 
-    updateScript = gitUpdater {
-      # No nicer place to look for latest version.
-      url = "https://github.com/sqlite/sqlite.git";
-      # Expect tags like "version-3.43.0".
-      rev-prefix = "version-";
-    };
+    updateScript = writeShellScript "update-sqlite" ''
+      set -euo pipefail
+      export PATH="${lib.makeBinPath [ common-updater-scripts ]}:$PATH"
+      version=$(list-git-tags --url=https://github.com/sqlite/sqlite | sed -n 's/^version-//p' | sort --version-sort | tail -n 1)
+      update-source-version "$UPDATE_NIX_ATTR_PATH" "$version"
+      update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" \
+        --source-key=docsrc \
+        --ignore-same-version
+    '';
   };
 
   __structuredAttrs = true;
