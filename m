From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cvxpy: 1.9.4 -> 1.10.0
Date: Sun, 20 Dec 2026 17:36:15 +0000
Message-ID: <605137.patch.f698ef42a48a@nixpkgs.nixlore.dev>
In-Reply-To: <605137@nixpkgs.nixlore.dev>
References: <605137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605137/commits/f698ef42a48a6341337b4626e92fb5169b15403e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxpy/cvxpy/compare/v1.9.4...v1.10.0

Changelog: https://github.com/cvxpy/cvxpy/releases/tag/v1.10.0
---
 .../python-modules/cvxpy/default.nix          | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index b48b2feae68d..25ba3db480b8 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -8,6 +8,7 @@
   numpy,
   pybind11,
   setuptools,
+  setuptools-scm,
 
   # dependencies
   clarabel,
@@ -28,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cvxpy";
-  version = "1.9.4";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cvxpy";
     repo = "cvxpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/PHf9Yd2X+TvEljLkl9J770CWBy9QCBQnLEyIAq4jVI=";
+    hash = "sha256-E+TxZ9TKkU3jqtII3JqujdT9BsNoycC5TKJMPF39pK8=";
   };
 
   postPatch =
@@ -51,8 +52,12 @@ buildPythonPackage (finalAttrs: {
     numpy
     pybind11
     setuptools
+    setuptools-scm
   ];
 
+  # setuptools-scm derives the version from git metadata, which fetchFromGitHub does not keep
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
   pythonRelaxDeps = [
     "sparsediffpy"
   ];
@@ -79,6 +84,11 @@ buildPythonPackage (finalAttrs: {
     export LDFLAGS="-lgomp"
   '';
 
+  # Tests import cvxcore from the source tree instead of the installed wheel
+  postBuild = ''
+    cp build/lib.*/cvxpy/cvxcore/python/_cvxcore*.so cvxpy/cvxcore/python/
+  '';
+
   enabledTestPaths = [ "cvxpy" ];
 
   disabledTests = [
@@ -98,16 +108,6 @@ buildPythonPackage (finalAttrs: {
     "test_oprelcone_1_m1_k3_complex"
     "test_oprelcone_1_m3_k1_complex"
     "test_oprelcone_2"
-
-    # `use_indirect` was dropped from the SCS python bindings in 3.3.0:
-    # https://github.com/bodono/scs-python/pull/189
-    "test_scs_options"
-
-    # Numerical assertions failing with scs 3.3.0.
-    "test_dist_ratio"
-    "test_sdp_problem"
-    "test_variable_name_conflict"
-    "test_vector2norm"
   ];
 
   pythonImportsCheck = [ "cvxpy" ];
