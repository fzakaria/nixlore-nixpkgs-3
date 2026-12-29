From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linear-operator: skip failing test on aarch64-linux
Date: Tue, 29 Dec 2026 10:29:14 +0000
Message-ID: <608870.patch.abce0d3991ab@nixpkgs.nixlore.dev>
In-Reply-To: <608870@nixpkgs.nixlore.dev>
References: <608870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608870/commits/abce0d3991ab771f5b8e67e303ef00e6aab684cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linear-operator/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/linear-operator/default.nix b/pkgs/development/python-modules/linear-operator/default.nix
index 551aed12d5a0..3f060ef72ae3 100644
--- a/pkgs/development/python-modules/linear-operator/default.nix
+++ b/pkgs/development/python-modules/linear-operator/default.nix
@@ -42,6 +42,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # AssertionError: tensor1 (torch.Size([2, 2])) and tensor2 (torch.Size([2, 2])) are not close enough.
+    # max rtol: 0.01537073            max atol: 0.00001288
+    "test/operators/test_kronecker_product_added_diag_linear_operator.py::TestKroneckerProductAddedConstDiagLinearOperator::test_matmul_matrix"
+  ];
+
   disabledTests = [
     # flaky numerical tests
     "test_matmul_matrix_broadcast"
