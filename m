From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parso: 0.8.7 -> 0.8.8
Date: Tue, 29 Dec 2026 20:22:45 +0000
Message-ID: <609091.patch.01865bcc20c5@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/01865bcc20c5dc7ef4de2cfea79e241650201462
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Necessary (but not sufficient) to make Jedi work for Python 3.15. A
  future PR will bump Jedi accordingly, which will then support Python
  3.15.

- Eliminates the need for disabling the Python 3.15 tests.
---
 pkgs/development/python-modules/parso/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index 3a9e1e00db85..9439a9aff3f3 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -9,25 +9,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parso";
-  version = "0.8.7";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "parso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpWoxLIvNt4QQh/r57iAvX3Zebet3mihb5efOWLhYI8=";
+    hash = "sha256-9ZzO1xU93Xj/00RXixLABrSpyPT8KcpfubpZ4oZM/IM=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.15") [
-    # Expected exception mismatches
-    "test_python_exception_matches"
-  ];
-
   meta = {
     description = "Python Parser";
     homepage = "https://parso.readthedocs.io/en/latest/";
