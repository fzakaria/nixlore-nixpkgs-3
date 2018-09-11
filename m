From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] pythonPackages.python-coveralls: init at 2.9.1
Date: Tue, 11 Sep 2018 17:07:46 +0000
Message-ID: <46531.patch.d44af2043c56@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/d44af2043c56e31ea496154c979b413513ea9371
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - fetchPypi
 - test are not run becuase require seperate repository
 - full meta
---
 .../python-coveralls/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-coveralls/default.nix

diff --git a/pkgs/development/python-modules/python-coveralls/default.nix b/pkgs/development/python-modules/python-coveralls/default.nix
new file mode 100644
index 000000000000..48151ac56487
--- /dev/null
+++ b/pkgs/development/python-modules/python-coveralls/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pyyaml
+, requests
+, coverage
+, six
+, pytest
+, pytestpep8
+, pytestcov
+, httpretty
+}:
+
+buildPythonPackage rec {
+  version = "2.9.1";
+  pname = "python-coveralls";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "736dda01f64beda240e1500d5f264b969495b05fcb325c7c0eb7ebbfd1210b70";
+  };
+
+  # Relax version contraint
+  patchPhase = ''
+    sed -i 's/coverage==4.0.3/coverage>=4.0.3/' setup.py
+  '';
+
+  checkInputs = [ pytest pytestpep8 pytestcov httpretty ];
+  propagatedBuildInputs = [ pyyaml requests coverage six ];
+
+  checkPhase = ''
+    py.test coveralls/tests.py
+  '';
+
+  # tests require pulling in seperate repository
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = http://github.com/z4r/python-coveralls;
+    description = "Python interface to coveralls.io API";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ae41753bb79..4087d2e8e7c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4106,6 +4106,8 @@ in {
 
   python-ctags3 = callPackage ../development/python-modules/python-ctags3 { };
 
+  python-coveralls = callPackage ../development/python-modules/python-coveralls { };
+
   junos-eznc = callPackage ../development/python-modules/junos-eznc {};
 
   raven = callPackage ../development/python-modules/raven { };
