From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] throne: add update script for srslist
Date: Thu, 17 Dec 2026 13:56:02 +0000
Message-ID: <603778.patch.351c543bdb62@nixpkgs.nixlore.dev>
In-Reply-To: <603778@nixpkgs.nixlore.dev>
References: <603778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603778/commits/351c543bdb62303b3b1387b25a9ab2f6657ead26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 39 ++++++++++--------------------
 pkgs/by-name/th/throne/update.sh   | 11 +++++++++
 2 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100755 pkgs/by-name/th/throne/update.sh

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 9874e4e23992..6de8441daf23 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -4,9 +4,7 @@
 
   buildGoModule,
   fetchFromGitHub,
-  fetchurl,
   makeDesktopItem,
-  nix-update-script,
 
   protobuf,
   protoc-gen-go,
@@ -17,13 +15,6 @@
   ninja,
 
   qt6Packages,
-
-  # To get the latest revision go to the rule-set branch and get the revision of the last commit
-  # Link: https://github.com/throneproj/routeprofiles/tree/rule-set
-  throne-srslist-info ? {
-    rev = "570200c88e2bdc691250b5bc9c9c0a0366e4cdfa";
-    hash = "sha256-UsYKYi2RFYfK+VsTYEbexWGo4HrT+VXWVWLWZsmKvmc=";
-  },
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1a/CtwUQacpw2hBVDUfOjriyBY5pucBjHog6QlGGeJQ=";
   };
 
+  # This is updated to the latest revision every time the update script is run
+  passthru.srslist = fetchFromGitHub {
+    name = "throne-${finalAttrs.version}-srslist";
+    owner = "throneproj";
+    repo = "routeprofiles";
+    rev = "e741f5b3de438793ce379ab813c7a211f84fb34b";
+    hash = "sha256-CEdEWXmw92A9c2yln0wcAPE8ggCiZFHlDIXJBYSM9Mg=";
+  };
+
   # NKR_ELEVATION_HINT contains spaces
   __structuredAttrs = true;
   strictDeps = true;
@@ -69,17 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
   # suppress errors in 3rdparty/simple-protobuf
   env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
 
-  preBuild =
-    let
-      srslist = fetchurl {
-        name = "throne-srslist-${throne-srslist-info.rev}.h";
-        url = "https://raw.githubusercontent.com/throneproj/routeprofiles/${throne-srslist-info.rev}/srslist.h";
-        hash = throne-srslist-info.hash;
-      };
-    in
-    ''
-      ln -s ${srslist} ./srslist.h
-    '';
+  preBuild = ''
+    ln -s ${finalAttrs.passthru.srslist}/srslist.h ./srslist.h
+  '';
 
   # we'll wrap manually
   dontWrapQtApps = true;
@@ -172,12 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--subpackage"
-      "core"
-    ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Qt based cross-platform GUI proxy configuration manager";
diff --git a/pkgs/by-name/th/throne/update.sh b/pkgs/by-name/th/throne/update.sh
new file mode 100755
index 000000000000..f8d7d9ba9e63
--- /dev/null
+++ b/pkgs/by-name/th/throne/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+#shellcheck shell=bash
+set -euo pipefail
+
+nix-update throne --subpackage core
+
+url="https://api.github.com/repos/throneproj/routeprofiles/commits/rule-set"
+rev="$(curl -fsSL "$url" | jq -r .sha)"
+update-source-version throne.srslist "$rev" --source-key=out --version-key=rev
+
