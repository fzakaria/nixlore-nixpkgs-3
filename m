From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.tstr: disable broken test
Date: Sun, 20 Dec 2026 16:17:54 +0000
Message-ID: <605111.patch.0b939cb37a8d@nixpkgs.nixlore.dev>
In-Reply-To: <605111@nixpkgs.nixlore.dev>
References: <605111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605111/commits/0b939cb37a8d628c913a625ebef22ba42c8e45fc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tstr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tstr/default.nix b/pkgs/development/python-modules/tstr/default.nix
index 648822f433a7..481332a2214d 100644
--- a/pkgs/development/python-modules/tstr/default.nix
+++ b/pkgs/development/python-modules/tstr/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  disabledTestPaths = [
+    # python added an extra space in repr of Interpolation.expression
+    "tests/test_compat.py::TestTString::test_debug_specifier"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
