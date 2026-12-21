From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onnxscript: skip failing test
Date: Mon, 21 Dec 2026 09:15:25 +0000
Message-ID: <605394.patch.8c6516ee530d@nixpkgs.nixlore.dev>
In-Reply-To: <605394@nixpkgs.nixlore.dev>
References: <605394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605394/commits/8c6516ee530d30c491c553f8cd898f97d729c0d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnx 1.24.0 regression
---
 .../development/python-modules/onnxscript/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
index cdf1c42dfcb7..4da02c56b9c5 100644
--- a/pkgs/development/python-modules/onnxscript/default.nix
+++ b/pkgs/development/python-modules/onnxscript/default.nix
@@ -45,6 +45,17 @@ buildPythonPackage (finalAttrs: {
     ONNX_SCRIPT_RELEASE = "1";
   };
 
+  postPatch =
+    # Skip test_reduce_log_sum_exp_float16_large_sum added in onnx 1.24:
+    # the test model uses a numerically unstable log(sum(exp(x))) implementation which overflows
+    # float16 for large sums.
+    ''
+      substituteInPlace tests/functions/onnxfns2_test.py \
+        --replace-fail \
+          '"test_reduce_log_sum_exp_empty_set",' \
+          '"test_reduce_log_sum_exp_empty_set", "test_reduce_log_sum_exp_float16_large_sum",'
+    '';
+
   build-system = [
     setuptools
   ];
