From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.habitipy: drop
Date: Fri, 25 Dec 2026 01:11:06 +0000
Message-ID: <607097.patch.b4b37e585a00@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/b4b37e585a00c4d2674179043a34fc3003c59c56
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/habitipy/default.nix       | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/habitipy/default.nix

diff --git a/pkgs/development/python-modules/habitipy/default.nix b/pkgs/development/python-modules/habitipy/default.nix
deleted file mode 100644
index 08c1d85003b0..000000000000
--- a/pkgs/development/python-modules/habitipy/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hypothesis,
-  pkg-resources-backport,
-  plumbum,
-  pytestCheckHook,
-  requests,
-  responses,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "habitipy";
-  version = "0.3.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ASMfreaK";
-    repo = "habitipy";
-    tag = "v${version}";
-    hash = "sha256-AEeTCrxLXkokRRnNUfW4y23Qdh8ek1F88GmCPLGb84A=";
-  };
-
-  build-system = [
-    pkg-resources-backport
-    setuptools
-  ];
-
-  dependencies = [
-    plumbum
-    requests
-    setuptools
-  ];
-
-  nativeCheckInputs = [
-    hypothesis
-    pytestCheckHook
-    responses
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  disabledTests = [
-    # network access
-    "test_content_cache"
-    # hypothesis.errors.InvalidArgument: tests/test_cli.py::test_data is a function that returns a Hypothesis strategy, but pytest has collected it as a test function.
-    "test_data"
-  ];
-
-  pythonImportsCheck = [ "habitipy" ];
-
-  meta = {
-    description = "Tools and library for Habitica restful API";
-    mainProgram = "habitipy";
-    homepage = "https://github.com/ASMfreaK/habitipy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5f87adf8c875..1ecc4e84046e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -378,6 +378,7 @@ mapAliases {
   grpc_google_iam_v1 = throw "'grpc_google_iam_v1' has been renamed to/replaced by 'grpc-google-iam-v1'"; # Converted to throw 2025-10-29
   gtimelog = throw "'gtimelog' has been renamed to/replaced by 'gtimelog'"; # Converted to throw 2025-10-29
   guzzle_sphinx_theme = throw "'guzzle_sphinx_theme' has been renamed to/replaced by 'guzzle-sphinx-theme'"; # Converted to throw 2025-10-29
+  habitipy = throw "'habitipy' was removed because Home Assistant now uses 'habiticalib'"; # added 2026-12-24
   hahomematic = throw "hahomematic has been superseded by aiohomematic"; # added 2025-08-16
   HAP-python = throw "'HAP-python' has been renamed to/replaced by 'hap-python'"; # Converted to throw 2025-10-29
   hcs_utils = throw "'hcs_utils' has been renamed to/replaced by 'hcs-utils'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b15084f2356..86d1d3ecc22a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7612,8 +7612,6 @@ self: super: with self; {
 
   habiticalib = callPackage ../development/python-modules/habiticalib { };
 
-  habitipy = callPackage ../development/python-modules/habitipy { };
-
   habluetooth = callPackage ../development/python-modules/habluetooth { };
 
   hachoir = callPackage ../development/python-modules/hachoir { };
