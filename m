From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selenium: 4.40.0 -> 4.55.0
Date: Thu, 31 Dec 2026 00:24:53 +0000
Message-ID: <609635.patch.772797c5f9a2@nixpkgs.nixlore.dev>
In-Reply-To: <609635@nixpkgs.nixlore.dev>
References: <609635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609635/commits/772797c5f9a2a4f97ec38e888d59f58db0a4ca5c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SeleniumHQ/selenium/compare/selenium-4.40.0...selenium-4.55.0

Changelog: https://github.com/SeleniumHQ/selenium/blob/selenium-4.55.0/py/CHANGES
---
 .../python-modules/selenium/default.nix         | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index a7398f1f0ea2..a56775740cef 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -7,7 +7,6 @@
   certifi,
   pytestCheckHook,
   trio,
-  trio-typing,
   trio-websocket,
   typing-extensions,
   websocket-client,
@@ -23,20 +22,22 @@
 
 buildPythonPackage rec {
   pname = "selenium";
-  version = "4.40.0";
+  version = "4.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SeleniumHQ";
     repo = "selenium";
     tag = "selenium-${version}" + lib.optionalString (lib.versions.patch version != "0") "-python";
-    hash = "sha256-Yfm2kpAmmEUP+m48PQf09UvFPeGBxd0ukqTtVah5h+E=";
+    hash = "sha256-YMkOLMkX6+1AnNRJx0BNNc6sLd7H1n1OdZZjeWWb2Rs=";
   };
 
   patches = [ ./dont-build-the-selenium-manager.patch ];
 
   preConfigure = ''
     cd py
+
+    echo '__version__ = "${version}"' > selenium/_version.py
   '';
 
   postInstall = ''
@@ -65,7 +66,6 @@ buildPythonPackage rec {
   dependencies = [
     certifi
     trio
-    trio-typing
     trio-websocket
     typing-extensions
     urllib3
@@ -73,11 +73,6 @@ buildPythonPackage rec {
   ]
   ++ urllib3.optional-dependencies.socks;
 
-  pythonRemoveDeps = [
-    "types-certifi"
-    "types-urllib3"
-  ];
-
   nativeCheckInputs = [
     filetype
     pytestCheckHook
@@ -87,9 +82,6 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # ERROR without error context
-    "test/selenium/webdriver/common/bidi_webextension_tests.py"
-    "test/selenium/webdriver/firefox/ff_installs_addons_tests.py"
     # Fails to find browsers during test phase
     "test/selenium"
   ]
@@ -117,6 +109,7 @@ buildPythonPackage rec {
   };
 
   meta = {
+    changelog = "https://github.com/SeleniumHQ/selenium/blob/${src.tag}/py/CHANGES";
     description = "Bindings for Selenium WebDriver";
     homepage = "https://selenium.dev/";
     license = lib.licenses.asl20;
