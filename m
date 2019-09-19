From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] pythonPackages.pyperf: 1.6.0 -> 1.6.1
Date: Thu, 19 Sep 2019 11:08:03 +0000
Message-ID: <69090.patch.ae9b48b3a429@nixpkgs.nixlore.dev>
In-Reply-To: <69090@nixpkgs.nixlore.dev>
References: <69090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69090/commits/ae9b48b3a42986ae4b4b23a6521341747a615999
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perf was renamed to pyperf [1] to avoid confusion with Linux perf
project.

[1] https://github.com/vstinner/pyperf/commit/60eb936a87e287c578e85ab33b8b9a91d609ba53
---
 .../python-modules/perf/default.nix           | 43 -------------------
 .../python-modules/pyperf/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/perf/default.nix
 create mode 100644 pkgs/development/python-modules/pyperf/default.nix

diff --git a/pkgs/development/python-modules/perf/default.nix b/pkgs/development/python-modules/perf/default.nix
deleted file mode 100644
index 6c209ba8da02..000000000000
--- a/pkgs/development/python-modules/perf/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, six
-, statistics
-, pythonOlder
-, nose
-, psutil
-, contextlib2
-, mock
-, unittest2
-, isPy27
-, python
-}:
-
-buildPythonPackage rec {
-  pname = "perf";
-  version = "1.6.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1vrv83v8rhyl51yaxlqzw567vz5a9qwkymk3vqvcl5sa2yd3mzgp";
-  };
-
-  checkInputs = [ nose psutil ] ++
-    lib.optionals isPy27 [ contextlib2 mock unittest2 ];
-  propagatedBuildInputs = [ six ] ++
-    lib.optionals (pythonOlder "3.4") [ statistics ];
-
-  # tests not included in pypi repository
-  doCheck = false;
-
-  checkPhase = ''
-    ${python.interpreter} -m nose
-  '';
-
-  meta = with lib; {
-    description = "Python module to generate and modify perf";
-    homepage = https://github.com/vstinner/perf;
-    license = licenses.mit;
-    maintainers = [ maintainers.costrouc ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
new file mode 100644
index 000000000000..51a08e1f7ea8
--- /dev/null
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, six
+, statistics
+, pythonOlder
+, nose
+, psutil
+, contextlib2
+, mock
+, unittest2
+, isPy27
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "pyperf";
+  version = "1.6.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8d0143a22a13ee10c997a648f30b82cdc40175d5a20b11055ae058a82e45d371";
+  };
+
+  checkInputs = [ nose psutil ] ++
+    lib.optionals isPy27 [ contextlib2 mock unittest2 ];
+  propagatedBuildInputs = [ six ] ++
+    lib.optionals (pythonOlder "3.4") [ statistics ];
+
+  # tests not included in pypi repository
+  doCheck = false;
+
+  checkPhase = ''
+    ${python.interpreter} -m nose
+  '';
+
+  meta = with lib; {
+    description = "Python module to generate and modify perf";
+    homepage = "https://pyperf.readthedocs.io/";
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6bc54ebef679..8f9f0d6627c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -821,7 +821,7 @@ in {
 
   pdfx = callPackage ../development/python-modules/pdfx { };
 
-  perf = callPackage ../development/python-modules/perf { };
+  pyperf = callPackage ../development/python-modules/pyperf { };
 
   perfplot = callPackage ../development/python-modules/perfplot { };
 
