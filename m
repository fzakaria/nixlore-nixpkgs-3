From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python313Packages.comicapi: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:39 +0000
Message-ID: <603980.patch.17ef40d14386@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/17ef40d14386dab0239c1de71d10dd64c657c8d5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223639.oY9HlDOwYF0jHOB7eQE4UVxEHAul1ribvLLD1n0f8Ac@z>

---
 pkgs/development/python-modules/comicapi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/comicapi/default.nix b/pkgs/development/python-modules/comicapi/default.nix
index 8bf544179073..8cf84687e464 100644
--- a/pkgs/development/python-modules/comicapi/default.nix
+++ b/pkgs/development/python-modules/comicapi/default.nix
@@ -63,7 +63,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues optional-dependencies;
 
-  pythonRelaxDeps = [ "pycountry" ];
+  pythonRelaxDeps = [
+    "pycountry"
+    "rapidfuzz"
+  ];
 
   disabledTests = [
     # AssertionError
