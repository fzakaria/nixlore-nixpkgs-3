From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Add python package ascikit-plot 0.3.7
Date: Sun, 10 May 2020 21:51:00 +0000
Message-ID: <87551.patch.01ce7859f3dc@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551/commits/01ce7859f3dc2878bffcc1933e462953d8a2cee6
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-plot/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-plot/default.nix

diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
new file mode 100644
index 000000000000..bf7d260d28cc
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-plot/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, matplotlib
+, scipy
+, scikitlearn
+, joblib
+, pytest
+, python
+}:
+
+buildPythonPackage rec {
+  version = "0.3.7";
+  pname = "scikit-plot";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2c7948817fd2dc06879cfe3c1fdde56a8e71fa5ac626ffbe79f043650baa6242";
+  };
+
+  buildInputs = [  ];
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ matplotlib scikitlearn scipy joblib ];
+
+  doCheck = false;
+
+  checkPhase = ''
+    pytest scikitplot/tests
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/reiinakano/scikit-plot";
+    description = "An intuitive library to add plotting functionality to scikit-learn objects. ";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 887336658dce..d7470102c976 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7358,6 +7358,8 @@ in {
   pyensembl = callPackage ../development/python-modules/pyensembl { };
 
   gffutils = callPackage ../development/python-modules/gffutils { };
+
+  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
 });
 
 in fix' (extends overrides packages)
