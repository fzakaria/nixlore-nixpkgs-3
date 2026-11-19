From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/53] python3Packages.onnxscript: skip failing test
Date: Thu, 19 Nov 2026 16:44:51 +0000
Message-ID: <590520.patch.a7b2aab7e247@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/a7b2aab7e2472cf25dc751d387520f04a6b59f43
X-GitHub-Login: hatch01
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
