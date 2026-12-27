From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-wineland{,-v3,-wow64}-bin: use a single update script
Date: Sun, 27 Dec 2026 02:16:10 +0000
Message-ID: <607862.patch.b016552e97e5@nixpkgs.nixlore.dev>
In-Reply-To: <607862@nixpkgs.nixlore.dev>
References: <607862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607862/commits/b016552e97e576eb96d91318b3d4de29c702125f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-bin/package.nix       | 4 ++++
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix    | 9 +--------
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 9 +--------
 3 files changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index 60752c1e8b94..b3dee1d8e879 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -23,6 +23,10 @@ mkProtonBinDerivation (finalAttrs: {
   };
 
   passthru.updateScript = proton-bin-update-script {
+    extraAttrs = [
+      "proton-wineland-v3-bin"
+      "proton-wineland-wow64-bin"
+    ];
     latestVersionCommand = ''
       curl -fsSL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
         | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index 1aa4a40ef39d..caa5179bfebd 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -2,11 +2,11 @@
   lib,
   fetchzip,
   mkProtonBinDerivation,
-  proton-bin-update-script,
 }:
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
+  # nixpkgs-update: no auto update
   version = "11.0-20261226";
 
   steamDisplayName = "Proton-Wineland-v3";
@@ -22,13 +22,6 @@ mkProtonBinDerivation (finalAttrs: {
     };
   };
 
-  passthru.updateScript = proton-bin-update-script {
-    latestVersionCommand = ''
-      curl -fsSL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
-        | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
-    '';
-  };
-
   meta = {
     description = "Proton distribution with native Wayland support, built for x86-64-v3 processors";
     longDescription = ''
diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 33f1cfc11e81..3b8059165421 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -2,11 +2,11 @@
   lib,
   fetchzip,
   mkProtonBinDerivation,
-  proton-bin-update-script,
 }:
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
+  # nixpkgs-update: no auto update
   version = "11.0-20261226";
 
   steamDisplayName = "Proton-Wineland-wow64";
@@ -22,13 +22,6 @@ mkProtonBinDerivation (finalAttrs: {
     };
   };
 
-  passthru.updateScript = proton-bin-update-script {
-    latestVersionCommand = ''
-      curl -fsSL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
-        | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
-    '';
-  };
-
   meta = {
     description = "Proton distribution with native Wayland support, built with Wine's WoW64 mode";
     longDescription = ''
