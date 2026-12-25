From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-can: 4.6.1 -> 4.7.0
Date: Fri, 25 Dec 2026 09:45:59 +0000
Message-ID: <607162.patch.5aa2bf00ccf9@nixpkgs.nixlore.dev>
In-Reply-To: <607162@nixpkgs.nixlore.dev>
References: <607162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607162/commits/5aa2bf00ccf969b318f1f34e561a6fdd9200bd52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hardbyte/python-can/releases/tag/v4.7.0
---
 .../python-modules/python-can/default.nix     | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/python-can/default.nix b/pkgs/development/python-modules/python-can/default.nix
index 210f66365d91..10bb0391db98 100644
--- a/pkgs/development/python-modules/python-can/default.nix
+++ b/pkgs/development/python-modules/python-can/default.nix
@@ -18,18 +18,20 @@
   uptime,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-can";
-  version = "4.6.1";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hardbyte";
     repo = "python-can";
-    tag = "v${version}";
-    hash = "sha256-yF/Ir9FUf9Q8GINeT0H4SixzZGetqumU5N6O3GT3M6A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RIFZ2VSQp/7kS7xI16nXYSTrC90wZAqRl/Vx1nso/S4=";
   };
 
+  pythonRelaxDeps = [ "wrapt" ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -42,8 +44,6 @@ buildPythonPackage rec {
     wrapt
   ];
 
-  pythonRelaxDeps = [ "wrapt" ];
-
   optional-dependencies = {
     serial = [ pyserial ];
     seeedstudio = [ pyserial ];
@@ -57,11 +57,20 @@ buildPythonPackage rec {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ optional-dependencies.serial;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+    # skips timing sensitive tests
+    export CI=1
+  '';
 
   disabledTestPaths = [
     # We don't support all interfaces
     "test/test_interface_canalystii.py"
+    "test/test_interface_gs_usb.py"
+    # Requires installed console scripts on PATH
+    "test/test_scripts.py"
   ];
 
   disabledTests = [
@@ -78,22 +87,16 @@ buildPythonPackage rec {
     "test_gap"
   ];
 
-  preCheck = ''
-    export PATH="$PATH:$out/bin";
-    # skips timing senstive tests
-    export CI=1
-  '';
-
   pythonImportsCheck = [ "can" ];
 
   meta = {
     description = "CAN support for Python";
     homepage = "https://python-can.readthedocs.io";
-    changelog = "https://github.com/hardbyte/python-can/releases/tag/${src.tag}";
+    changelog = "https://github.com/hardbyte/python-can/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [
       fab
       sorki
     ];
   };
-}
+})
