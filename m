From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.msgspec: skip some tests on 32-bit time
Date: Sat, 12 Dec 2026 15:19:51 +0000
Message-ID: <601400.patch.837ffda1bd1e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/837ffda1bd1e240a035c6534392360bf7dab21d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151951.rTxFUVR66GnHLpohOHfRSnQFH010E4Ih0P8V8ZdQmyc@z>

Also switch to finalAttrs so we can do rebuild avoidance trick
without Lix warning about it.
---
 .../python-modules/msgspec/default.nix        | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 48c80b938ddf..716a96565f15 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   attrs,
@@ -21,7 +22,7 @@
   tomli-w,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "msgspec";
   version = "0.22.0";
   pyproject = true;
@@ -29,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "msgspec";
     repo = "msgspec";
-    tag = version;
+    tag = finalAttrs.version;
     # Note that this hash changes after some time after release because they
     # use `$Format:%d$` in msgspec/_version.py, and GitHub produces different
     # tarballs depending on whether tagged commit is the last commit, see
@@ -49,8 +50,8 @@ buildPythonPackage rec {
       pre-commit
       pyright
     ]
-    ++ optional-dependencies.doc
-    ++ optional-dependencies.test;
+    ++ finalAttrs.optional-dependencies.doc
+    ++ finalAttrs.optional-dependencies.test;
     doc = [
       furo
       ipython
@@ -63,8 +64,8 @@ buildPythonPackage rec {
       msgpack
       pytest
     ]
-    ++ optional-dependencies.yaml
-    ++ optional-dependencies.toml;
+    ++ finalAttrs.optional-dependencies.yaml
+    ++ finalAttrs.optional-dependencies.toml;
     toml = [ tomli-w ];
     yaml = [ pyyaml ];
   };
@@ -76,13 +77,20 @@ buildPythonPackage rec {
   # `tests/typing` runs type checkers
   enabledTestPaths = [ "tests/unit" ];
 
+  # FIXME(time32)
+  ${if stdenv.hostPlatform.is32bit then "disabledTests" else null} = [
+    "test_timestamp32_upper"
+    "test_timestamp64_upper"
+    "test_timestamp96_upper"
+  ];
+
   pythonImportsCheck = [ "msgspec" ];
 
   meta = {
     description = "Module to handle JSON/MessagePack";
     homepage = "https://github.com/msgspec/msgspec";
-    changelog = "https://github.com/msgspec/msgspec/releases/tag/${src.tag}";
+    changelog = "https://github.com/msgspec/msgspec/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
