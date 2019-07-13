From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pythonPackages.kmapper: init at 1.2.0
Date: Sat, 13 Jul 2019 00:39:53 +0000
Message-ID: <64689.patch.f0ca4b170ed3@nixpkgs.nixlore.dev>
In-Reply-To: <64689@nixpkgs.nixlore.dev>
References: <64689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64689/commits/f0ca4b170ed32b553b3435a6c0bd90b1de8d4a19
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kmapper/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/kmapper/default.nix

diff --git a/pkgs/development/python-modules/kmapper/default.nix b/pkgs/development/python-modules/kmapper/default.nix
new file mode 100644
index 000000000000..3904473f1a3e
--- /dev/null
+++ b/pkgs/development/python-modules/kmapper/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, scikitlearn
+, numpy
+, scipy
+, jinja2
+, pytest
+, networkx
+, matplotlib
+, python-igraph
+, plotly
+, ipywidgets
+}:
+
+buildPythonPackage rec {
+  pname = "kmapper";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0879294680c5d01a928847b818a3c4e07eded3f602f96e510858e68e74fa3783";
+  };
+
+  propagatedBuildInputs = [
+    scikitlearn
+    numpy
+    scipy
+    jinja2
+  ];
+
+  checkInputs = [
+    pytest
+    networkx
+    matplotlib
+    python-igraph
+    plotly
+    ipywidgets
+  ];
+
+  checkPhase = ''
+    pytest test --ignore test/test_drawing.py
+  '';
+
+  meta = with lib; {
+    description = "Python implementation of Mapper algorithm for Topological Data Analysis";
+    homepage = http://kepler-mapper.scikit-tda.org;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9e096bc11d5..a18e6c66ca7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3827,6 +3827,8 @@ in {
 
   pika-pool = callPackage ../development/python-modules/pika-pool { };
 
+  kmapper = callPackage ../development/python-modules/kmapper { };
+
   kmsxx = (callPackage ../development/libraries/kmsxx {
     inherit (pkgs.kmsxx) stdenv;
     inherit (pkgs) pkgconfig;
