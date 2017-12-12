From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] stestr: init at 1.1.0
Date: Tue, 12 Dec 2017 15:18:04 +0000
Message-ID: <32602.patch.9c93d2797dbe@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/9c93d2797dbee74db682331c4c4af1a6716ac2c0
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stestr/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/stestr/default.nix

diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
new file mode 100644
index 000000000000..0d49b84a4ac1
--- /dev/null
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, fixtures, testtools
+, subunit
+, pyyaml
+, six, future, ddt
+, coverage, mock, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "stestr";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1xiz8q4yp164gzsxigb24cz9v6klmg2axm8hphjkh6zhnp7538fs";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    subunit
+    fixtures
+    six
+    testtools
+    pyyaml
+    future
+  ];
+
+  # subunit2sql is not packaged, hacking is not packaged
+  doCheck = false;
+  checkInputs = [
+    # hacking
+    # subunit2sql
+    sphinx
+    mock
+    coverage
+    ddt
+  ];
+
+  meta = with lib;{
+    description = "A parallel Python test runner built around subunit";
+    homepage = http://stestr.readthedocs.io/en/latest/;
+    license = licenses.asl20;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce79d2df4a0b..7d02ff453018 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19174,6 +19174,8 @@ in {
 
   testtools = callPackage ../development/python-modules/testtools { };
 
+  stestr = callPackage ../development/python-modules/stestr { };
+
   traitlets = callPackage ../development/python-modules/traitlets { };
 
   python_mimeparse = buildPythonPackage rec {
