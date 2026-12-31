From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eiswarnung: 2.0.0 -> 3.0.0
Date: Thu, 31 Dec 2026 16:04:19 +0000
Message-ID: <609879.patch.51a6c66a4f81@nixpkgs.nixlore.dev>
In-Reply-To: <609879@nixpkgs.nixlore.dev>
References: <609879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609879/commits/51a6c66a4f811595a50f6477486edad74e6f9006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eiswarnung/default.nix     | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/eiswarnung/default.nix b/pkgs/development/python-modules/eiswarnung/default.nix
index a2e4d509091a..b1d7247e8d1d 100644
--- a/pkgs/development/python-modules/eiswarnung/default.nix
+++ b/pkgs/development/python-modules/eiswarnung/default.nix
@@ -4,52 +4,54 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  uv-build,
   pyprojectVersionPatchHook,
-  pytest-asyncio,
+  pytest-asyncio_0,
   pytest-cov-stub,
-  pytestCheckHook,
-  pytz,
+  pytest9_1CheckHook,
+  syrupy,
+  tzdata,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "eiswarnung";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-eiswarnung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/61qrRfD7/gaEcvFot34HYXOVLWwTDi/fvcgHDTv9u0=";
+    hash = "sha256-sdUVt3CF7XAkdvcgv0I4m4Ug1E6PT0zNUssCDHsodfQ=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  pythonRelaxDeps = [ "pytz" ];
+  pythonRelaxBuildSystem = true;
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     aiohttp
-    pytz
+    tzdata
     yarl
   ];
 
   nativeCheckInputs = [
     aresponses
-    pytest-asyncio
+    pytest-asyncio_0
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [ "eiswarnung" ];
 
   meta = {
-    description = "Module for getting Eiswarning API forecasts";
+    description = "Module for getting Eiswarnung API forecasts";
     homepage = "https://github.com/klaasnicolaas/python-eiswarnung";
     changelog = "https://github.com/klaasnicolaas/python-eiswarnung/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
