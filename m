From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.awkward: 2.15.1 -> 2.16.0
Date: Thu, 24 Dec 2026 16:18:15 +0000
Message-ID: <606968.patch.dbfaea475014@nixpkgs.nixlore.dev>
In-Reply-To: <606968@nixpkgs.nixlore.dev>
References: <606968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606968/commits/dbfaea4750145f12871ec870401f2d1aab6e6b27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/awkward/compare/v2.15.1...v2.16.0

Changelog: https://github.com/scikit-hep/awkward/releases/tag/v2.16.0
---
 .../development/python-modules/awkward/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 13183c88f57e..675f7e6d15d3 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -6,6 +6,7 @@
   # build-system
   hatch-fancy-pypi-readme,
   hatchling,
+  pyyaml,
 
   # dependencies
   awkward-cpp,
@@ -14,6 +15,7 @@
   packaging,
 
   # tests
+  lark,
   numba,
   numexpr,
   pandas,
@@ -24,21 +26,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awkward";
-  version = "2.15.1";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xRk+OCkEZsYD/CPcY8JKoL3YsdCXbCXgcl7nmMG7a3w=";
+    hash = "sha256-jL+n6FetGkyu0rg95CrYQ7UisObuz9J/claYxUp2CxM=";
   };
 
   build-system = [
     hatch-fancy-pypi-readme
     hatchling
+    pyyaml
   ];
 
+  # The CUDA signature table is generated rather than tracked in the Git repository.
+  preBuild = ''
+    python dev/generate-kernel-signatures.py
+  '';
+
   dependencies = [
     awkward-cpp
     fsspec
@@ -52,10 +60,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     fsspec
+    lark
     numba
     numexpr
     pandas
     pyarrow
+    pyyaml
     pytest-xdist
     pytestCheckHook
   ];
