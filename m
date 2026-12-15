From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lightgbm: fix package imports
Date: Tue, 15 Dec 2026 16:19:33 +0000
Message-ID: <602836.patch.ebbaca91cb57@nixpkgs.nixlore.dev>
In-Reply-To: <602836@nixpkgs.nixlore.dev>
References: <602836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602836/commits/ebbaca91cb573d29eb03e04163b427f91e95bbc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/564546 we switched to using
lightgbm.src for sources instead of the pypi sdist, but forgot to also
move the python sources into the right place for them to be picked up.

Also move them into place, and extend pythonImportsCheck to try
importing lightgbm.basic, to serve as a regression test.

Fixes #601368

(cherry picked from commit 7f129496609ed9405df595271e291426ed858310)
---
 pkgs/development/python-modules/lightgbm/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index cac358823843..faa68c2c07f1 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -54,10 +54,13 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ;
   pyproject = true;
 
-  # These need to be in the root for the build to work.
-  # The tarballs on PyPi are structured the same.
+  # These need to be in the root for the build to work,
+  # and the python sources to be present in the output.
   postUnpack = ''
     mv source/python-package/{pyproject.toml,README.rst} source/
+    mv source/python-package/lightgbm source/
+    mv source/VERSION.txt source/lightgbm/
+    rm source/.gitignore
   '';
 
   build-system = [
@@ -126,7 +129,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     scikit-learn = [ scikit-learn ];
   };
 
-  pythonImportsCheck = [ "lightgbm" ];
+  pythonImportsCheck = [
+    "lightgbm"
+    "lightgbm.basic"
+  ];
 
   meta = {
     description = "Fast, distributed, high performance gradient boosting (GBDT, GBRT, GBM or MART) framework";
