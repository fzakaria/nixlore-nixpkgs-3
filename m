From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.orjson: turn into wrapper around meteorjson
Date: Thu, 24 Dec 2026 09:42:26 +0000
Message-ID: <606832.patch.4e1733bb0ebe@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/4e1733bb0ebe678e86584739e12a9f9b1fc2476d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094226.j2NI5Hm4g1sVZU-pVVEukN0eG-arSxvrf4vhkVS7Af4@z>

(cherry picked from commit e62237027905b00a410d1360c91aac5bb3a97ba3)
---
 .../python-modules/orjson/default.nix         | 64 ++++++++-----------
 1 file changed, 25 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 52c6d9d67991..6d8845adb7bf 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -1,21 +1,16 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
   # build-system
-  rustPlatform,
+  flit-core,
 
-  # native dependencies
-  libiconv,
+  # dependencies
+  meteorjson,
 
   # tests
-  numpy,
-  psutil,
   pytestCheckHook,
-  python-dateutil,
-  pytz,
 
   # for passthru.tests
   falcon,
@@ -27,39 +22,36 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orjson";
-  version = "3.13.0";
+  inherit (meteorjson) version;
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ijl";
-    repo = "orjson";
-    tag = finalAttrs.version;
-    hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
+    owner = "conda-forge";
+    repo = "orjson-feedstock";
+    # https://github.com/conda-forge/orjson-feedstock/pull/1
+    rev = "51622bfa44eb4ee01cab2403ca89cf4a498330c7";
+    hash = "sha256-5v/EDgETeUu7077eUUPn6K3MEx+UWNPdxeJuL5vE7FA=";
   };
 
-  patches = [
-    # fix missing target_arch checks for avx512 feature
-    ./cross-arch-compat.patch
-  ];
+  sourceRoot = "${finalAttrs.src.name}/recipe/orjson-shim";
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-2D+P3TyJkJuLexikbwJZ9Og9dIoQVEKTtIp3xPT2VYM=";
-  };
+  postPatch = ''
+    ls -al
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core>=3.4,<4' flit_core
+  '';
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
+  build-system = [ flit-core ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  dependencies = [ meteorjson ];
 
   nativeCheckInputs = [
-    numpy
-    psutil
     pytestCheckHook
-    python-dateutil
-    pytz
+  ];
+
+  enabledTestPaths = [
+    "../test_orjson_alias.py"
+    "../test_security_fixes.py"
   ];
 
   pythonImportsCheck = [ "orjson" ];
@@ -75,14 +67,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
-    homepage = "https://github.com/ijl/orjson";
-    changelog = "https://github.com/ijl/orjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ misuzu ];
+    description = "Alias that makes `import orjson` load meteorjson";
+    license = lib.licenses.mpl20;
+    inherit (meteorjson.meta) changelog homepage maintainers;
   };
 })
