From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-format: cleanup, fix
Date: Sat, 26 Dec 2026 09:35:42 +0000
Message-ID: <607566.patch.49514c8e6dce@nixpkgs.nixlore.dev>
In-Reply-To: <607566@nixpkgs.nixlore.dev>
References: <607566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607566/commits/49514c8e6dcef8666ec2762bf494cb04582d5903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake-format/package.nix | 51 ++++++++++++++++++------
 1 file changed, 38 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
index c54ab8ddb4e5..6ad8bfe56a4e 100644
--- a/pkgs/by-name/cm/cmake-format/package.nix
+++ b/pkgs/by-name/cm/cmake-format/package.nix
@@ -1,32 +1,57 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cmake-format";
   version = "0.6.13";
-  # The source distribution does not build because of missing files.
-  format = "wheel";
-
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    format = "wheel";
-    pname = "cmakelang";
-    sha256 = "0kmggnfbv6bba75l3zfzqwk0swi90brjka307m2kcz2w35kr8jvn";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cheshirekow";
+    repo = "cmake_format";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bJMO+ijy1kUzGrmrUbkETsUpMU5rYE9KOksRqMt7CYs=";
   };
 
+  postPatch =
+    # setup.py calls setup() 5 times (cmakelang, cmake-annotate, cmake-format,
+    # cmake-lint, cmake-parse), which is incompatible with PEP 517 builds.
+    # Keep only the first setup() call, which contains all the code and console
+    # script entry points, and rename the distribution to cmake-format.
+    # The Python module name remains cmakelang.
+    ''
+      awk '/^setup\(/ { count++; if (count == 2) exit } { print }' setup.py > setup.py.tmp
+      mv setup.py.tmp setup.py
+    ''
+    # Otherwise, pythonMetadataCheckPhase fails with:
+    #   No package metadata was found for cmake-format
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'name="cmakelang"' \
+          'name="cmake-format"'
+    '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   dependencies = with python3Packages; [
-    autopep8
-    flake8
     jinja2
-    pylint
     pyyaml
     six
   ];
 
-  doCheck = false;
+  pythonImportsCheck = [ "cmakelang" ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
 
   meta = {
     description = "Source code formatter for cmake listfiles";
