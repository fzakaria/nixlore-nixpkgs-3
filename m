From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tldextract: drop syrupy
Date: Fri, 01 Jan 2027 13:41:29 +0000
Message-ID: <610155.patch.674ab06bb09e@nixpkgs.nixlore.dev>
In-Reply-To: <610155@nixpkgs.nixlore.dev>
References: <610155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610155/commits/674ab06bb09ed194030471f61894ca89bd077a89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was only used in tests/test_release.py.
---
 pkgs/development/python-modules/tldextract/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index d7d24907f066..239d6cec414c 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -12,7 +12,6 @@
   setuptools,
   setuptools-scm,
   sybil,
-  syrupy_5,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -44,11 +43,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     responses
     sybil
-    syrupy_5
   ];
 
   # tests upstream release automation, we don't want this
-  disabledTests = [ "test_happy_path" ];
+  disabledTestPaths = [ "tests/test_release.py" ];
 
   pythonImportsCheck = [ "tldextract" ];
 
