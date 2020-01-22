From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fastavro: init at 0.22.9
Date: Wed, 22 Jan 2020 07:58:40 +0000
Message-ID: <78249.patch.a4058ef2666b@nixpkgs.nixlore.dev>
In-Reply-To: <78249@nixpkgs.nixlore.dev>
References: <78249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78249/commits/a4058ef2666bb0492940493ee87a6060b46d20de
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastavro/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastavro/default.nix

diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
new file mode 100644
index 000000000000..4d54737c3bf0
--- /dev/null
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, check-manifest
+, coverage
+, codecov
+, cython
+, flake8
+, lz4
+, numpy
+, pytest
+, pytestcov
+, python
+, python-snappy
+, twine
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "fastavro";
+  version = "0.22.9";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fc3a97187d51aea9ad5ebb02bcb7a579a62da6310788ed82fb1e22abcd0ec33b";
+  };
+  
+  nativeBuildInputs = [ cython ];
+  
+  propagatedBuildInputs = [ lz4 python-snappy ];
+  
+  preBuild = ''
+    FASTAVRO_USE_CYTHON=1 ${python.interpreter} setup.py build_ext -i
+  '';
+  
+  checkInputs = [
+    check-manifest
+    codecov
+    coverage
+    flake8
+    numpy
+    pytest
+    pytestcov
+    twine
+    wheel
+  ];
+  
+  # test_compression.py is missing zstandard package
+  checkPhase = ''
+    pytest tests --ignore=tests/test_compression.py
+  '';
+    
+  meta = with lib; {
+    description = "Fast read/write of AVRO files";
+    homepage = "https://github.com/fastavro/fastavro";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a93212d0c1f..fb1420542084 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3391,6 +3391,8 @@ in {
 
   exifread = callPackage ../development/python-modules/exifread { };
 
+  fastavro =  callPackage ../development/python-modules/fastavro { };
+
   fastimport = callPackage ../development/python-modules/fastimport { };
 
   fastpair = callPackage ../development/python-modules/fastpair { };
