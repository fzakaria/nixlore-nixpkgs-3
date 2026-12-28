From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syrupy: 7.0.4 -> 8.0.1
Date: Mon, 28 Dec 2026 02:53:56 +0000
Message-ID: <608314.patch.e069556ff886@nixpkgs.nixlore.dev>
In-Reply-To: <608314@nixpkgs.nixlore.dev>
References: <608314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608314/commits/e069556ff886d149e7df978815ec099ad1c0d3e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/syrupy-project/syrupy/compare/v7.0.4...v8.0.1

Changelog: https://github.com/syrupy-project/syrupy/blob/v8.0.1/CHANGELOG.md
---
 .../python-modules/syrupy/default.nix         | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 5238973d9854..d22b0fba0a6a 100644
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
+  version = "8.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JGMT3YZATFmO+QUg+ZHmRfYAPmTc00ptSLtIWGMA+xU=";
+    hash = "sha256-LaClMYpqxGJ0eOT5PaNYGqO5ROxOJhnzA/YUsaPIkC4=";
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
