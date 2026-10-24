From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cvxpy: move cvxopt to optional-dependencies
Date: Sat, 24 Oct 2026 10:31:17 +0000
Message-ID: <578271.patch.39c76a3b5b78@nixpkgs.nixlore.dev>
In-Reply-To: <578271@nixpkgs.nixlore.dev>
References: <578271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578271/commits/39c76a3b5b78d99438f552a42edd0bde3fcf04bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only lists cvxopt as an extra (CVXOPT, GLPK, GLPK_MI).
Via suitesparse, it pulled gfortran and gcc into the runtime closure
(1.4 GiB -> 625.4 MiB).

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/cvxpy/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index 981fc694dc6d..c8ed54a29fdf 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -12,7 +12,6 @@
 
   # dependencies
   clarabel,
-  cvxopt,
   highspy,
   osqp,
   qdldl,
@@ -20,6 +19,9 @@
   scs,
   sparsediffpy,
 
+  # optional-dependencies
+  cvxopt,
+
   # tests
   hypothesis,
   pytestCheckHook,
@@ -63,7 +65,6 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     clarabel
-    cvxopt
     highspy
     numpy
     osqp
@@ -73,10 +74,17 @@ buildPythonPackage (finalAttrs: {
     sparsediffpy
   ];
 
+  optional-dependencies = {
+    CVXOPT = [ cvxopt ];
+    GLPK = [ cvxopt ];
+    GLPK_MI = [ cvxopt ];
+  };
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # Required flags from https://github.com/cvxpy/cvxpy/releases/tag/v1.1.11
   preBuild = lib.optionalString useOpenmp ''
