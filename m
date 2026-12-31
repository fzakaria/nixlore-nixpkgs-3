From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.syrupy: 7.0.4 -> 8.0.2
Date: Thu, 31 Dec 2026 11:25:57 +0000
Message-ID: <609787.patch.3bd5d9712aa9@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/3bd5d9712aa9664cbb80ed5cf95b8b161cf93456
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/syrupy-project/syrupy/compare/v7.0.4...v8.0.2

Changelog: https://github.com/syrupy-project/syrupy/blob/v8.0.2/CHANGELOG.md
---
 .../python-modules/syrupy/default.nix         | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 5238973d9854..5357213f5d1c 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -4,6 +4,10 @@
   fetchFromGitHub,
   hatchling,
   hypothesis,
+  numpy,
+  pandas,
+  pillow,
+  pixelmatch,
   pydantic,
   pytest,
   pytest-xdist,
@@ -12,27 +16,37 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "syrupy";
-  version = "7.0.4";
+  version = "8.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JGMT3YZATFmO+QUg+ZHmRfYAPmTc00ptSLtIWGMA+xU=";
+    hash = "sha256-i0duK1FeaQGB6T/OSdX1JWsklcPh/63Sd8IVCEEjk4Y=";
   };
 
   build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
 
+  optional-dependencies = {
+    visual = [
+      pillow
+      pixelmatch
+    ];
+  };
+
   nativeCheckInputs = [
     hypothesis
     invoke
+    numpy
+    pandas
     pydantic
     pytest
     pytest-xdist
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   checkPhase = ''
     runHook preCheck
