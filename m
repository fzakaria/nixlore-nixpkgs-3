From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.pyomie: 1.1.3 -> 1.2.4
Date: Sat, 19 Dec 2026 22:23:45 +0000
Message-ID: <604828.patch.da01d4eb5403@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/da01d4eb54034f144787e7566451bd7bd574115e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222345.UIISfXAV8-Gr8Z17W3YQZIf0hEk_A4FQtTg__49CwG4@z>

Diff: https://github.com/luuuis/pyomie/compare/v1.1.3...v1.2.4

Changelog: https://github.com/luuuis/pyomie/releases/tag/v1.2.4
---
 .../python-modules/pyomie/default.nix         | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pyomie/default.nix b/pkgs/development/python-modules/pyomie/default.nix
index 16c54bbf9915..eadfa09640f1 100644
--- a/pkgs/development/python-modules/pyomie/default.nix
+++ b/pkgs/development/python-modules/pyomie/default.nix
@@ -1,52 +1,60 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   click,
   deepdiff,
   fetchFromGitHub,
-  poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   rich,
   typer,
+  tzdata,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyomie";
-  version = "1.1.3";
+  version = "1.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luuuis";
     repo = "pyomie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gsCPqKBzQ0nA47WT30PesGuJ4/jicYsFXl04KQ8H/KQ=";
+    hash = "sha256-ca3ha7MpqheJt6Ei1mI7D0oIc8t+4G5ixdNkuK6LfFM=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.13,<0.14' uv_build
+  '';
 
-  pythonRelaxDeps = [
-    "click"
-    "typer"
-  ];
+  build-system = [ uv-build ];
 
   dependencies = [
     aiohttp
-    click
-    rich
-    typer
+    tzdata
   ];
 
+  optional-dependencies = {
+    cli = [
+      click
+      rich
+      typer
+    ];
+  };
+
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     deepdiff
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "pyomie" ];
 
