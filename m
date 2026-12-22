From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.typed-argparse: re-enable tests
Date: Tue, 22 Dec 2026 17:29:50 +0000
Message-ID: <606045.patch.bea4be441a7a@nixpkgs.nixlore.dev>
In-Reply-To: <606045@nixpkgs.nixlore.dev>
References: <606045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606045/commits/bea4be441a7a3b7734fe86ecdc5264ab2b62e39d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fixes have been committed and these are now passing.
---
 .../python-modules/typed-argparse/default.nix | 23 -------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
index 3d986d299a25..214268dc66bc 100644
--- a/pkgs/development/python-modules/typed-argparse/default.nix
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   hatchling,
   typing-extensions,
   pytestCheckHook,
@@ -44,28 +43,6 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
   ];
 
-  # The test suite checks for exact output in a way that seems fragile to
-  # cosmetic changes in Python's argparse output, and means some tests fail on
-  # more recent releases.  Disable the affected tests while we're waiting for
-  # upstream fixes.
-  #
-  # https://github.com/typed-argparse/typed-argparse/pull/82
-  # https://github.com/typed-argparse/typed-argparse/issues/84
-  disabledTests =
-    lib.optionals (pythonAtLeast "3.14") [
-      "test_nargs_with_choices__literal_illegal_default"
-      "test_nargs_with_choices__enum_illegal_default"
-      "test_bindings_check"
-      "test_check_reserved_names"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
-      "test_dynamic_choices"
-      "test_literal__basics"
-      "test_enum__basics[False]"
-      "test_enum__basics[True]"
-      "test_subparsers_common_args__subparser_after_positional"
-    ];
-
   pythonImportsCheck = [ "typed_argparse" ];
 
   passthru.updateScript =
