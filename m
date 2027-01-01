From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.probatio: skip test broken by hypothesis 6.178.0
Date: Fri, 01 Jan 2027 00:15:25 +0000
Message-ID: <609987.patch.d5d59c2648d4@nixpkgs.nixlore.dev>
In-Reply-To: <609987@nixpkgs.nixlore.dev>
References: <609987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609987/commits/d5d59c2648d4181041805ed7e29cf63a6e66003f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/probatio/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/probatio/default.nix b/pkgs/development/python-modules/probatio/default.nix
index 7af30f69fda4..19b969d639c2 100644
--- a/pkgs/development/python-modules/probatio/default.nix
+++ b/pkgs/development/python-modules/probatio/default.nix
@@ -46,13 +46,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "probatio" ];
 
-  disabledTests = [
-    # AssertionError: emitted schema narrows
-    "test_emitted_openapi_never_narrows"
+  disabledTestPaths = [
+    # broken by https://github.com/NixOS/nixpkgs/pull/608223
+    "tests/test_fuzz_engine.py::test_matches_voluptuous"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Data validation library for Python";
     homepage = "https://github.com/frenck/probatio";
