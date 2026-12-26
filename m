From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowaqi: 3.1.0 -> 3.1.0-unstable-2026-12-11
Date: Sat, 26 Dec 2026 14:16:59 +0000
Message-ID: <607653.patch.ed16404a1291@nixpkgs.nixlore.dev>
In-Reply-To: <607653@nixpkgs.nixlore.dev>
References: <607653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607653/commits/ed16404a1291507dc026a542119bebc051f36aab
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226141659.uwFEGC8OZGrDiu3mMCrHMByFgQ7gYYiTZackvfx3zYw@z>

Track latest commit on the main branch. Upstream changes are mostly
dependency updates and a build system change from poetry to hatchling
(and uv for development environments).

Additionally, the test dependency aresponses has been removed and
aiointercept has been added. The recent build failures have been caused
by aresponses including pytest-asyncio_0 which shadowed pytest-asyncio
required by aiowaqi. Due to an incompatibility with pytest 9.2
pytest-asyncio_0 prevented tests to pass.

Code diff: https://github.com/joostlek/python-waqi/compare/v3.1.0...5701884326b51e7c1796255cf5d32e3fbeacbd8c

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/aiowaqi/default.nix        | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/aiowaqi/default.nix b/pkgs/development/python-modules/aiowaqi/default.nix
index 38473486785b..b5a94fc6a088 100644
--- a/pkgs/development/python-modules/aiowaqi/default.nix
+++ b/pkgs/development/python-modules/aiowaqi/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
   aiohttp,
-  aresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  pyprojectVersionPatchHook,
+  hatchling,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -13,23 +12,19 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "aiowaqi";
-  version = "3.1.0";
+  version = "3.1.0-unstable-2026-12-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-waqi";
-    tag = "v${version}";
-    hash = "sha256-YWTGEOSSkZ0XbZUE3k+Dn9qg8Pmwip9wCp8e/j1D9io=";
+    rev = "5701884326b51e7c1796255cf5d32e3fbeacbd8c";
+    hash = "sha256-iaAhtYzhHYFTGPAa0GqSUJ+FMKl1ibK+WvygE+O0y3g=";
   };
 
-  build-system = [ poetry-core ];
-
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -37,7 +32,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    aresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
@@ -48,17 +43,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiowaqi" ];
 
-  disabledTests = [
-    # Upstream mocking fails
-    "test_search"
-  ];
-
-  pytestFlags = [ "--snapshot-update" ];
-
   meta = {
     description = "Module to interact with the WAQI API";
     homepage = "https://github.com/joostlek/python-waqi";
-    changelog = "https://github.com/joostlek/python-waqi/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
