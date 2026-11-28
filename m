From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.riden: 1.2.1 -> 2.1.0
Date: Sat, 28 Nov 2026 08:38:03 +0000
Message-ID: <594498.patch.6ff55d774aea@nixpkgs.nixlore.dev>
In-Reply-To: <594498@nixpkgs.nixlore.dev>
References: <594498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594498/commits/6ff55d774aea993039f4da3d39e456033900ca44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128083803.vz0m0-Sa020htoL6LSYTUjiJMHp_ATkbrRKz4LlW0yo@z>

Diff: https://github.com/acc15/riden/compare/v1.2.1...v2.1.0

Changelog: https://github.com/acc15/riden/releases/tag/v2.1.0
---
 .../python-modules/riden/default.nix          | 56 ++++++++++---------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/riden/default.nix b/pkgs/development/python-modules/riden/default.nix
index c0f35bfc1927..3e7008511271 100644
--- a/pkgs/development/python-modules/riden/default.nix
+++ b/pkgs/development/python-modules/riden/default.nix
@@ -1,52 +1,56 @@
 {
   lib,
   buildPythonPackage,
-  click,
+  bleak,
   fetchFromGitHub,
   modbus-tk,
-  poetry-core,
-  pyprojectVersionPatchHook,
-  pyserial,
-  setuptools,
+  uv-build,
+  pytest-asyncio,
+  pytestCheckHook,
+  tenacity,
+  tmodbus,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "riden";
-  version = "1.2.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "geeksville";
+    owner = "acc15";
     repo = "riden";
-    tag = version;
-    hash = "sha256-uR1CsVsGn/QC4krHaxl6GqRnTPbFdRaqyMEl2RVMHPU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZGLvw0W4xNmdl/HMIqqqcHUm1ZUWny6W7TR71ffi2Fk=";
   };
 
-  build-system = [
-    poetry-core
-    setuptools
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.13.7,<0.14.0" "uv_build"
+  '';
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  pythonRelaxDeps = [ "bleak" ];
+
+  build-system = [ uv-build ];
 
   dependencies = [
-    click
-    modbus-tk
-    pyserial
+    bleak
+    tmodbus
+    tenacity
+  ]
+  ++ tmodbus.optional-dependencies.async-serial;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
   ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "riden" ];
 
   meta = {
     description = "Module for Riden RD power supplies";
-    homepage = "https://github.com/geeksville/riden";
-    changelog = "https://github.com/geeksville/Riden/releases/tag/${version}";
+    homepage = "https://github.com/acc15/riden";
+    changelog = "https://github.com/acc15/riden/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
