From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.stestr: init at 2.6.0
Date: Thu, 30 Jan 2020 16:30:00 +0000
Message-ID: <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
In-Reply-To: <78879@nixpkgs.nixlore.dev>
References: <78879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78879/commits/d298702cae5e112481ad11113b07523f229db530
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python Parallel test runner.

Used in qiskit tests.
---
 .../python-modules/stestr/default.nix         | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/stestr/default.nix

diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
new file mode 100644
index 000000000000..f63373521b27
--- /dev/null
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, pythonOlder
+, buildPythonPackage
+, fetchPypi
+, cliff
+, fixtures
+, future
+, pbr
+, pythonSubunit
+, pyyaml
+, six
+, testtools
+, voluptuous
+  # check inputs
+, doc8
+, ddt
+, coverage
+, sphinx
+, pytest
+, sqlalchemy
+}:
+
+buildPythonPackage rec {
+  pname = "stestr";
+  version = "2.6.0";
+
+  # setup versioning requires either sdist tarball or upstream git access.
+  # So forced to use pre-built sdist from Pypi, but fine b/c tests included.
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "040ryqdml2x2klf8l1alsg0jg79s7s6rsz9w9v7mwa183mq5qjnn";
+  };
+
+  propagatedBuildInputs = [
+    cliff
+    fixtures
+    future
+    pbr
+    pythonSubunit
+    pyyaml
+    six
+    testtools
+    voluptuous
+  ];
+
+  # remove test requirements that aren't in Nix.
+  prePatch = ''
+    substituteInPlace test-requirements.txt --replace "subunit2sql>=1.8.0" "" --replace "hacking<1.2.0,>=1.1.0" ""
+  '';
+
+  checkInputs = [
+    coverage  # "needed" for checking (in test-requirements.txt), though not used
+    doc8
+    ddt
+    pytest
+    sphinx
+  ];
+  pythonCheckImports = [ "stestr" ];
+  checkPhase = ''
+    export PATH=$out/bin:$PATH  # add stestr to path
+    export HOME=$(mktemp -d)    # some tests require home for tempfiles
+    stestr init # for test_load.py
+    pytest \
+      --ignore-glob='**/test_sql.py'  # requires subunit2sql
+  '';
+
+  meta = with lib; {
+    description = "A parallel Python test runner built around subunit";
+    homepage = "https://github.com/mtreinish/stestr" ;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f400f59eadd7..a39fcaa17dfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5929,6 +5929,10 @@ in {
 
   python_statsd = callPackage ../development/python-modules/python_statsd { };
 
+  stestr = callPackage ../development/python-modules/stestr {
+    pythonSubunit = self.subunit;
+  };
+
   stompclient = callPackage ../development/python-modules/stompclient { };
 
   subdownloader = callPackage ../development/python-modules/subdownloader { };
