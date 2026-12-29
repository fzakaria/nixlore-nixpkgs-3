From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.control: cleanup
Date: Tue, 29 Dec 2026 23:12:27 +0000
Message-ID: <609197.patch.fe3d71452d36@nixpkgs.nixlore.dev>
In-Reply-To: <609197@nixpkgs.nixlore.dev>
References: <609197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609197/commits/fe3d71452d369654be0bcbc10e6a7369abd652da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/control/default.nix        | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
index dfbd5152580b..15d5c048ef43 100644
--- a/pkgs/development/python-modules/control/default.nix
+++ b/pkgs/development/python-modules/control/default.nix
@@ -2,20 +2,28 @@
   lib,
   stdenv,
   buildPythonPackage,
-  cvxopt,
   fetchFromGitHub,
   fetchpatch,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   matplotlib,
   numpy,
+  scipy,
+
+  # optional-dependencies
+  cvxopt,
+
+  # tests
   numpydoc,
   pytest-timeout,
   pytestCheckHook,
-  scipy,
-  setuptools-scm,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "control";
   version = "0.10.2";
   pyproject = true;
@@ -23,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-control";
     repo = "python-control";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-E9RZDUK01hzjutq83XdLr3d97NwjmQzt65hqVg2TBGE=";
   };
 
@@ -46,9 +54,9 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    matplotlib
     numpy
     scipy
-    matplotlib
   ];
 
   optional-dependencies = {
@@ -62,7 +70,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # Use a headless matplotlib backend on Darwin
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -78,9 +86,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python Control Systems Library";
-    changelog = "https://github.com/python-control/python-control/releases/tag/${src.tag}";
+    changelog = "https://github.com/python-control/python-control/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/python-control/python-control";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ Peter3579 ];
   };
-}
+})
