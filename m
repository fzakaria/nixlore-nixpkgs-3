From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydeconz: 120 -> 121
Date: Sat, 26 Dec 2026 11:24:41 +0000
Message-ID: <607605.patch.494654b9fedf@nixpkgs.nixlore.dev>
In-Reply-To: <607605@nixpkgs.nixlore.dev>
References: <607605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607605/commits/494654b9fedf34d97b6dc339db2b4293f4f300b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kane610/deconz/releases/tag/v121
---
 .../python-modules/pydeconz/default.nix       | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pydeconz/default.nix b/pkgs/development/python-modules/pydeconz/default.nix
index f0e2d04658cf..6dd1aac0f873 100644
--- a/pkgs/development/python-modules/pydeconz/default.nix
+++ b/pkgs/development/python-modules/pydeconz/default.nix
@@ -8,29 +8,25 @@
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
+  tomlkit,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydeconz";
-  version = "120";
+  version = "121";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "Kane610";
     repo = "deconz";
-    tag = "v${version}";
-    hash = "sha256-L9v6j8CFc19TlcFBTm3YCQG1nS78uIUfERB6mfwzMNM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cqqYEWd1sDL/6Xs4IeIcXwFXy2b6M9sUJFIqWtvsdHU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==77.0.3" "setuptools" \
-      --replace-fail "wheel==" "wheel>="
-  '';
+  pythonRelaxBuildSystem = [ "setuptools" ];
+
+  pythonRemoveBuildSystem = [ "wheel" ];
 
   build-system = [ setuptools ];
 
@@ -44,6 +40,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-cov-stub
     pytestCheckHook
+    tomlkit
   ];
 
   pythonImportsCheck = [ "pydeconz" ];
@@ -51,9 +48,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python library wrapping the Deconz REST API";
     homepage = "https://github.com/Kane610/deconz";
-    changelog = "https://github.com/Kane610/deconz/releases/tag/v${version}";
+    changelog = "https://github.com/Kane610/deconz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pydeconz";
   };
-}
+})
