From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.sabctools: 9.7.2 -> 10.5.0
Date: Fri, 27 Nov 2026 19:39:22 +0000
Message-ID: <594319.patch.d0a96bff9840@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/d0a96bff9840cab36bc584af8c65b519f6939ee9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sabnzbd is the only consumer and requires exact major/minor match.
Update both packages through sabnzbd updater.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/package.nix           | 14 +-------------
 pkgs/by-name/sa/sabnzbd/update.sh             | 19 +++++--------------
 .../python-modules/sabctools/default.nix      | 11 +++++++----
 3 files changed, 13 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 93cab114733b..9dc58500a706 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -3,7 +3,6 @@
   coreutils,
   fetchFromGitHub,
   fetchpatch,
-  fetchPypi,
   python3Packages,
   unrar,
   _7zz,
@@ -13,9 +12,6 @@
 }:
 
 let
-  sabctoolsVersion = "10.5.0";
-  sabctoolsHash = "sha256-9j0+kY8Quz+4A+e4naw+Srh+KNbVGid4hrCov8M/msE=";
-
   path = lib.makeBinPath [
     coreutils
     unrar
@@ -71,15 +67,7 @@ python3Packages.buildPythonApplication rec {
     rarfile
     rebulk
     requests
-    # sabnzbd requires a specific version of sabctools
-    (sabctools.overridePythonAttrs (_: {
-      version = sabctoolsVersion;
-      src = fetchPypi {
-        pname = "sabctools";
-        version = sabctoolsVersion;
-        hash = sabctoolsHash;
-      };
-    }))
+    sabctools
     six
     starlette
     uvicorn
diff --git a/pkgs/by-name/sa/sabnzbd/update.sh b/pkgs/by-name/sa/sabnzbd/update.sh
index d4cd47cfb5e9..fbf022939d1c 100755
--- a/pkgs/by-name/sa/sabnzbd/update.sh
+++ b/pkgs/by-name/sa/sabnzbd/update.sh
@@ -1,23 +1,14 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix common-updater-scripts gnugrep gnused nurl
+#!nix-shell -i bash -p nix common-updater-scripts gnugrep
 
 # shellcheck shell=bash
 
 set -euo pipefail
 
 latestVersion=$(list-git-tags --url=https://github.com/sabnzbd/sabnzbd | grep -E '^[0-9.]+$' | sort --reverse --numeric-sort | head -n 1)
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; sabnzbd.version or (lib.getVersion sabnzbd)" | tr -d '"')
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-    echo "sabnzbd already latest version $latestVersion"
-    exit 0
-fi
-
-echo "sabnzbd updating $currentVersion -> $latestVersion"
 update-source-version sabnzbd "$latestVersion"
 
-sabctoolsVersion=$(curl -s "https://raw.githubusercontent.com/sabnzbd/sabnzbd/$latestVersion/requirements.txt" | grep sabctools | cut -f 3 -d =)
-sabctoolsHash=$(nurl --hash https://pypi.org/project/sabctools "$sabctoolsVersion")
-
-sed -i -E -e "s#sabctoolsVersion = \".*\"#sabctoolsVersion = \"$sabctoolsVersion\"#" ./pkgs/by-name/sa/sabnzbd/package.nix
-sed -i -E -e "s#sabctoolsHash = \".*\"#sabctoolsHash = \"$sabctoolsHash\"#" ./pkgs/by-name/sa/sabnzbd/package.nix
+# SABnzbd disables downloads if the sabctools major or minor version differs.
+src=$(nix-build --no-out-link -A sabnzbd.src)
+sabctoolsVersion=$(grep -Po '^sabctools==\K[0-9.]+$' "$src/requirements.txt")
+update-source-version python3Packages.sabctools "$sabctoolsVersion"
diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
index 067ff98b6e67..81e3b4e038aa 100644
--- a/pkgs/development/python-modules/sabctools/default.nix
+++ b/pkgs/development/python-modules/sabctools/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "sabctools";
-  version = "9.7.2";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vAxV9WipR6n8oQp4XPwIZ+2vUlZbGzZTKal3aZYpz0s=";
+    hash = "sha256-9j0+kY8Quz+4A+e4naw+Srh+KNbVGid4hrCov8M/msE=";
   };
 
   build-system = [
@@ -28,8 +28,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sabctools" ];
 
-  passthru.tests = {
-    inherit sabnzbd;
+  passthru = {
+    # SABnzbd's updater pins sabctools to the version required for downloads.
+    # nixpkgs-update: no auto update
+    updateScript = null;
+    tests = { inherit sabnzbd; };
   };
 
   meta = {
