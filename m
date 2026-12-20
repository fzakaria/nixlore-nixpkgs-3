From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_displaycal:_3.9.19_=E2=86=92_3.10.0?=
Date: Sun, 20 Dec 2026 16:56:44 +0000
Message-ID: <605121.patch.bfb2c7033081@nixpkgs.nixlore.dev>
In-Reply-To: <605121@nixpkgs.nixlore.dev>
References: <605121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605121/commits/bfb2c7033081cdc89a1449262b97e6cbc7be5dcf
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220165644.VfRWuyiSFdhunw89TqfLnezwci2gALeTjwCFnER5Y4Y@z>

This version has an experimental Qt backend which appears to be the
future, but I did not test it.
---
 pkgs/by-name/di/displaycal/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index 8375cc8170a9..8285a2da27e1 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -15,13 +15,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "displaycal";
-  version = "3.9.19";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "displaycal";
     inherit (finalAttrs) version;
-    hash = "sha256-GHx+2VwuxwdMQh6fxY6V/EQJE4CPxer39Aj/QlMWbrw=";
+    hash = "sha256-/esFzri6Hzx1Jpxp7pxMo5dXR1lqsNzQ4QZEEH0IPOE=";
   };
 
   nativeBuildInputs = [
@@ -31,15 +31,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ setuptools_80 ];
 
-  postPatch = ''
-    # 2 conflicting copies of bin/displaycal end up from the installation
-    # process (one from pyproject.toml’s gui-scripts, one from setup.py). Keep
-    # only the setup.py version. Replace key with an invalide name to be
-    # skipped.
-    substituteInPlace pyproject.toml \
-      --replace-fail "[project.gui-scripts]" "[_project.gui-scripts]" \
-  '';
-
   dependencies = with python3.pkgs; [
     build
     certifi
@@ -52,9 +43,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     psutil
     pychromecast
     pyglet
+    pyqtgraph
+    pyside6
     pyyaml
     send2trash
     zeroconf
+    qtpy
   ];
 
   buildInputs = [
