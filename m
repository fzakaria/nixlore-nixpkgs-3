From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] pythonPackages.runtest: init at 2.1.0
Date: Tue, 11 Sep 2018 17:07:49 +0000
Message-ID: <46531.patch.1e38a3fc6daa@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/1e38a3fc6daa0d76139e5b2cf1bdcec2be3e871c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - most of tests pass requires additional files not in repository
 - full meta
 - fetchPypi
---
 .../python-modules/runtest/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/runtest/default.nix

diff --git a/pkgs/development/python-modules/runtest/default.nix b/pkgs/development/python-modules/runtest/default.nix
new file mode 100644
index 000000000000..d6fac5816310
--- /dev/null
+++ b/pkgs/development/python-modules/runtest/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pycodestyle
+, pytestcov
+, python-coveralls
+}:
+
+buildPythonPackage rec {
+  version = "2.1.0";
+  pname = "runtest";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "008371d7ce6d103dbe63bf04ea166c36d69f46f6c2f1768b4d08b53f566bf8a9";
+  };
+
+  propagatedBuildInputs = [ pytest pycodestyle pytestcov python-coveralls ];
+
+  checkPhase = ''
+    py.test runtest/check.py
+    py.test runtest/extract.py
+    py.test runtest/scissors.py
+    py.test runtest/tuple_comparison.py
+  '';
+
+  # test files not included with pypi release
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/bast/runtest;
+    description = "Numerically tolerant end-to-end test library for scientific codes";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 817ac394ab96..0d226c0538cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -532,6 +532,8 @@ in {
 
   rlp = callPackage ../development/python-modules/rlp { };
 
+  runtest = callPackage ../development/python-modules/runtest { };
+
   rx = callPackage ../development/python-modules/rx { };
 
   sabyenc = callPackage ../development/python-modules/sabyenc { };
