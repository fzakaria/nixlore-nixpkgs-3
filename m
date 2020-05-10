From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Add pyensembl library (https://github.com/openvax/pyensembl)
Date: Sun, 10 May 2020 21:50:56 +0000
Message-ID: <87551.patch.8187b967d3ec@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551/commits/8187b967d3ec8ac43aff3fb3901308fcb0ac8d75
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datacache/default.nix      | 27 +++++++++++++++++++
 .../python-modules/gtfparse/default.nix       | 27 +++++++++++++++++++
 .../memoized-property/default.nix             | 26 ++++++++++++++++++
 .../python-modules/pyensembl/default.nix      | 27 +++++++++++++++++++
 .../python-modules/serializable/default.nix   | 26 ++++++++++++++++++
 .../python-modules/tinytimer/default.nix      | 26 ++++++++++++++++++
 .../python-modules/typechecks/default.nix     | 26 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 13 +++++++++
 8 files changed, 198 insertions(+)
 create mode 100644 pkgs/development/python-modules/datacache/default.nix
 create mode 100644 pkgs/development/python-modules/gtfparse/default.nix
 create mode 100644 pkgs/development/python-modules/memoized-property/default.nix
 create mode 100644 pkgs/development/python-modules/pyensembl/default.nix
 create mode 100644 pkgs/development/python-modules/serializable/default.nix
 create mode 100644 pkgs/development/python-modules/tinytimer/default.nix
 create mode 100644 pkgs/development/python-modules/typechecks/default.nix

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
new file mode 100644
index 000000000000..fa2160057433
--- /dev/null
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pandas, appdirs, progressbar33, requests, typechecks, nose, mock}:
+
+buildPythonPackage rec {
+  version = "1.1.5";
+  pname = "datacache";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b2ca31b2b9d3803a49645ab4f5b30fdd0820e833a81a6952b4ec3a68c8ee24a7";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks nose mock ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/openvax/datacache";
+    description = "Helpers for transparently downloading datasets";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/gtfparse/default.nix b/pkgs/development/python-modules/gtfparse/default.nix
new file mode 100644
index 000000000000..a612f438f976
--- /dev/null
+++ b/pkgs/development/python-modules/gtfparse/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, numpy, pandas }:
+
+buildPythonPackage rec {
+  version = "1.2.0";
+  pname = "gtfparse";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2f27aa2b87eb43d613edabf27f9c11147dc595c8683b440ac1d88e9acdb85873";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ numpy pandas];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/openvax/gtfparse";
+    description = " Parsing tools for GTF (gene transfer format) files ";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/memoized-property/default.nix b/pkgs/development/python-modules/memoized-property/default.nix
new file mode 100644
index 000000000000..1afb4855708c
--- /dev/null
+++ b/pkgs/development/python-modules/memoized-property/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  version = "1.0.3";
+  pname = "memoized-property";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4be4d0209944b9b9b678dae9d7e312249fe2e6fb8bdc9bdaa1da4de324f0fcf5";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/estebistec/python-memoized-property";
+    description = "A simple python decorator for defining properties that only run their fget function once ";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/pyensembl/default.nix b/pkgs/development/python-modules/pyensembl/default.nix
new file mode 100644
index 000000000000..f04ef79f6c47
--- /dev/null
+++ b/pkgs/development/python-modules/pyensembl/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, numpy, pandas, datacache, six, memoized-property, gtfparse, serializable, tinytimer, setuptools }:
+
+buildPythonPackage rec {
+  version = "1.8.5";
+  pname = "pyensembl";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "13dd05aba296e4acadb14de5a974e6f73834452851a36b9237917ae85b3e060f";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ numpy pandas datacache six memoized-property gtfparse serializable tinytimer serializable ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/openvax/pyensembl";
+    description = " Python interface to access reference genome features (such as genes, transcripts, and exons) from Ensembl ";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
new file mode 100644
index 000000000000..7aa2060ab065
--- /dev/null
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi,
+typechecks, six, simplejson}:
+buildPythonPackage rec {
+  version = "0.2.1";
+  pname = "serializable";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ec604e5df0c1236c06d190043a407495c4412dd6b6fd3b45a8514518173ed961";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ typechecks six simplejson ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/iskandr/serializable";
+    description = "Base class with serialization methods for user-defined Python objects";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/tinytimer/default.nix b/pkgs/development/python-modules/tinytimer/default.nix
new file mode 100644
index 000000000000..abeca46a4932
--- /dev/null
+++ b/pkgs/development/python-modules/tinytimer/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  version = "0.0.0";
+  pname = "tinytimer";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6ad13c8f01ab6094e58081a5367ffc4c5831f2d6b29034d2434d8ae106308fa5";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/iskandr/tinytimer";
+    description = "Tiny Python benchmarking library";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
new file mode 100644
index 000000000000..16004d1c038f
--- /dev/null
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  version = "0.1.0";
+  pname = "typechecks";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7d801a6018f60d2a10aa3debc3af65f590c96c455de67159f39b9b183107c83b";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/openvax/typechecks";
+    description = "Helper functions for runtime type checking";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e40fa679622e..66511f80723f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7343,6 +7343,19 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
+  typechecks = callPackage ../development/python-modules/typechecks { };
+
+  datacache = callPackage ../development/python-modules/datacache { };
+
+  memoized-property = callPackage ../development/python-modules/memoized-property { };
+
+  gtfparse = callPackage ../development/python-modules/gtfparse { };
+
+  serializable = callPackage ../development/python-modules/serializable { };
+
+  tinytimer = callPackage ../development/python-modules/tinytimer { };
+
+  pyensembl = callPackage ../development/python-modules/pyensembl { };
 });
 
 in fix' (extends overrides packages)
