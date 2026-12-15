From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jedi: 0.20.1 -> 0.20.2
Date: Tue, 15 Dec 2026 01:45:58 +0000
Message-ID: <602600.patch.189211ac4e5f@nixpkgs.nixlore.dev>
In-Reply-To: <602600@nixpkgs.nixlore.dev>
References: <602600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602600/commits/189211ac4e5f787d221ff38b62a21546bc967652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/davidhalter/jedi/compare/v0.20.1...v0.20.2

Changelog: https://github.com/davidhalter/jedi/blob/v0.20.2/CHANGELOG.rst
---
 .../python-modules/jedi/default.nix           | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index e1a9ec2ad63f..bf5414260816 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -18,16 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jedi";
-  version = "0.20.1";
+  version = "0.20.2";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.15"; # not yet supported by parso and jedi
-
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "jedi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s8ITHaV3cSpo0oMW7RmZ3PejmMoERC7RbNPcbIfWqA0=";
+    hash = "sha256-QiVcbwrkzsA38fDGZmjG2BLCoJypHGp+EGizpVbtbvs=";
     fetchSubmodules = true;
   };
 
@@ -44,19 +42,10 @@ buildPythonPackage (finalAttrs: {
     export HOME=$TMPDIR
   '';
 
-  disabledTests =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      # sensitive to platform, causes false negatives on darwin
-      "test_import"
-    ]
-    ++ lib.optionals stdenv.targetPlatform.useLLVM [
-      # InvalidPythonEnvironment: The python binary is potentially unsafe.
-      "test_create_environment_executable"
-      # AssertionError: assert ['', '.1000000000000001'] == ['', '.1']
-      "test_dict_keys_completions"
-      # AssertionError: assert ['', '.1000000000000001'] == ['', '.1']
-      "test_dict_completion"
-    ];
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # sensitive to platform, causes false negatives on darwin
+    "test_import"
+  ];
 
   meta = {
     changelog = "https://github.com/davidhalter/jedi/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
