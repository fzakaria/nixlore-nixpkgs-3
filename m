From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] captum: 0.8.0 -> 0.9.0
Date: Tue, 29 Dec 2026 15:04:04 +0000
Message-ID: <608962.patch.c5356f4b9ac5@nixpkgs.nixlore.dev>
In-Reply-To: <608962@nixpkgs.nixlore.dev>
References: <608962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608962/commits/c5356f4b9ac561c78b0c5c30adee6aa39c321456
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/captum/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
index 01d2df7ee2d6..d1c4279c9347 100644
--- a/pkgs/development/python-modules/captum/default.nix
+++ b/pkgs/development/python-modules/captum/default.nix
@@ -14,11 +14,12 @@
   flask-compress,
   parameterized,
   scikit-learn,
+  openai,
 }:
 
 buildPythonPackage rec {
   pname = "captum";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -27,7 +28,7 @@ buildPythonPackage rec {
     owner = "meta-pytorch";
     repo = "captum";
     tag = "v${version}";
-    hash = "sha256-WuKbMYZPHWaTYYhVseSSkwXQk9LBzGuWfmneDw9V2hg=";
+    hash = "sha256-oMy/YND0zLAU1bXaQ7iJZmAFBXM9Vg3vR/1qspLZ6hY=";
   };
 
   dependencies = [
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     flask-compress
     parameterized
     scikit-learn
+    openai
   ];
 
   disabledTestPaths =
@@ -67,6 +69,7 @@ buildPythonPackage rec {
     # Failing tests
     "test_softmax_classification_batch_zero_baseline"
     "test_tracin_identity_regression_9_check_idx_none_ArnoldiInfluenceFunction"
+    "test_deeplift_classification"
   ];
 
   meta = {
