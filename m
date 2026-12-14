From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.devpi-common: 4.1.1 -> 4.1.2
Date: Mon, 14 Dec 2026 16:25:58 +0000
Message-ID: <602380.patch.37b43014f10b@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/37b43014f10bd4f2f964d6a7958859cf35d7183d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes no longer used `tomli` dependency.

Move `packaging-legacy` from testing inputs to `dependencies`. It is
a runtime dependency upstream (found by and with with [friendly consent
from @srhb](
https://github.com/NixOS/nixpkgs/pull/600325#issuecomment-7590600607)).

(cherry picked from commit 669332db47f7512bc8ad29c13a90cc9647e99711)
---
 .../python-modules/devpi-common/default.nix   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 25777bb64fe6..89ead16ec79b 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -2,30 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # build-system
   setuptools,
 
   # dependencies
   lazy,
+  packaging-legacy,
   requests,
-  tomli,
 
   # tests
-  packaging-legacy,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-common";
-  version = "4.1.1";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "common-${finalAttrs.version}";
-    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   postPatch = ''
@@ -41,20 +41,23 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     lazy
+    packaging-legacy
     requests
-    tomli
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    packaging-legacy
   ];
 
   pythonImportsCheck = [ "devpi_common" ];
 
-  passthru = {
-    # bulk updater uses wrong tag
-    skipBulkUpdate = true;
+  passthru.skipBulkUpdate = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "common-[0-9.]+"
+    ];
   };
 
   meta = {
