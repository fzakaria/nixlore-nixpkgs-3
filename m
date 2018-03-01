From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.pytest-arraydiff: init at 0.2
Date: Thu, 01 Mar 2018 18:37:16 +0000
Message-ID: <36180.patch.c39bb318407a@nixpkgs.nixlore.dev>
In-Reply-To: <36180@nixpkgs.nixlore.dev>
References: <36180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36180/commits/c39bb318407ac23cea8188034572f063fca4462c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-arraydiff/default.nix              | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++--
 2 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pytest-arraydiff/default.nix

diff --git a/pkgs/development/python-modules/pytest-arraydiff/default.nix b/pkgs/development/python-modules/pytest-arraydiff/default.nix
new file mode 100644
index 000000000000..c77857afa7dc
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-arraydiff/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, python, numpy, six, pytest }:
+
+buildPythonPackage rec {
+  pname = "pytest-arraydiff";
+  version = "0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0145edfa8830aba07150fc09443da74d0ec4074e3de702445453415a744d3ad9";
+  };
+
+  propagatedBuildInputs = [ numpy six pytest ];
+
+  checkPhase = ''
+    ${python.interpreter} -c 'import pytest_arraydiff.plugin'
+    # The remaining tests depend on astropy, which in turn depends on pytest-arraydiff
+    # pytest -vv --arraydiff --cov pytest_arraydiff tests
+    # pytest -vv --cov pytest_arraydiff --cov-append tests
+  '';
+
+  meta = with lib; {
+    description = "Pytest plugin to help with comparing array output from tests";
+    homepage = https://github.com/astrofrog/pytest-arraydiff;
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16f206490dfb..0ddc164c4f98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3151,10 +3151,12 @@ in {
 
   pytest-httpbin = callPackage ../development/python-modules/pytest-httpbin { };
 
-  pytest-asyncio = callPackage ../development/python-modules/pytest-asyncio { };
-
   pytest-aiohttp = callPackage ../development/python-modules/pytest-aiohttp { };
 
+  pytest-arraydiff = callPackage ../development/python-modules/pytest-arraydiff { };
+
+  pytest-asyncio = callPackage ../development/python-modules/pytest-asyncio { };
+
   pytestcache = buildPythonPackage rec {
     name = "pytest-cache-1.0";
     src = pkgs.fetchurl {
