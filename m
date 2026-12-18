From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] cmake-format: cleanup, fix
Date: Fri, 18 Dec 2026 23:03:02 +0000
Message-ID: <604439.patch.75581db0b02e@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/75581db0b02e279e2f7ac99048c234b2117af9cd
X-GitHub-Login: Merded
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
