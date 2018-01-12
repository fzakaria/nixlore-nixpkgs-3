From: "Pallav Agarwal" <pallavagarwal07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add auquanToolbox(python package) with dependencies
Date: Fri, 12 Jan 2018 13:21:49 +0000
Message-ID: <33782.patch.49f16575832a@nixpkgs.nixlore.dev>
In-Reply-To: <33782@nixpkgs.nixlore.dev>
References: <33782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33782/commits/49f16575832af22795f7ae70aa89e1697a07f877
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auquantoolbox/default.nix  | 23 ++++++++++++++++
 .../pandas-datareader/default.nix             | 26 +++++++++++++++++++
 .../python-modules/requests-file/default.nix  | 20 ++++++++++++++
 .../python-modules/requests-ftp/default.nix   | 20 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++++++
 5 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/auquantoolbox/default.nix
 create mode 100644 pkgs/development/python-modules/pandas-datareader/default.nix
 create mode 100644 pkgs/development/python-modules/requests-file/default.nix
 create mode 100644 pkgs/development/python-modules/requests-ftp/default.nix

diff --git a/pkgs/development/python-modules/auquantoolbox/default.nix b/pkgs/development/python-modules/auquantoolbox/default.nix
new file mode 100644
index 000000000000..5c73e2cd7fb5
--- /dev/null
+++ b/pkgs/development/python-modules/auquantoolbox/default.nix
@@ -0,0 +1,23 @@
+{lib, fetchPypi, python, buildPythonPackage, isPy27, requests, pandas,
+numpy, pandas-datareader, requests-file, requests-ftp, plotly }:
+
+buildPythonPackage rec {
+  pname = "auquan_toolbox";
+  version = "2.0.8";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    sha256 = "1w1pck5mlz8hrb6rxvmipm5z9xzln9c6clkn7rzi4gl4rm42nlcl";
+  };
+
+  propagatedBuildInputs = [
+    requests pandas numpy pandas-datareader requests-file requests-ftp plotly
+  ];
+
+  meta = {
+    description = "Auquan Toolbox for developing strategies and backtesting.";
+    homepage = http://toolbox.auquan.com/;
+  };
+}
diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
new file mode 100644
index 000000000000..920ae1f34479
--- /dev/null
+++ b/pkgs/development/python-modules/pandas-datareader/default.nix
@@ -0,0 +1,26 @@
+{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, pandas, requests,
+requests-ftp, requests-file, python-dateutil, pytz, numpy, urllib3, idna,
+chardet, certifi, six }:
+
+buildPythonPackage rec {
+  pname = "pandas-datareader";
+  version = "0.5.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    sha256 = "1j8qzzpnk8h8annyz5a3iwx2yzw007i75fk9b0rz93151i4cl8vm";
+  };
+
+  disabled = isPyPy;
+  propagatedBuildInputs = [
+    pandas requests requests-ftp requests-file python-dateutil
+    pytz numpy urllib3 idna chardet certifi six
+  ];
+  doCheck = false;
+  meta = {
+    description = "Remote data access for pandas.";
+    homepage = https://github.com/pydata/pandas-datareader;
+  };
+}
diff --git a/pkgs/development/python-modules/requests-file/default.nix b/pkgs/development/python-modules/requests-file/default.nix
new file mode 100644
index 000000000000..a50b589179b1
--- /dev/null
+++ b/pkgs/development/python-modules/requests-file/default.nix
@@ -0,0 +1,20 @@
+{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, requests }:
+
+buildPythonPackage rec {
+  pname = "requests-file";
+  version = "1.4.3";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    sha256 = "1yp2jaxg3v86pia0q512dg3hz6s9y5vzdivsgrba1kds05ial14g";
+  };
+
+  disabled = isPyPy;
+  buildInputs = [ requests ];
+  meta = {
+    description = "File Transport Adapter for Requests";
+    homepage = http://github.com/dashea/requests-file;
+  };
+}
diff --git a/pkgs/development/python-modules/requests-ftp/default.nix b/pkgs/development/python-modules/requests-ftp/default.nix
new file mode 100644
index 000000000000..c4d7d3b0c8da
--- /dev/null
+++ b/pkgs/development/python-modules/requests-ftp/default.nix
@@ -0,0 +1,20 @@
+{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, requests }:
+
+buildPythonPackage rec {
+  pname = "requests-ftp";
+  version = "0.3.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    sha256 = "0yh5v21v36dsjsgv4y9dx4mmz35741l5jf6pbq9w19d8rfsww13m";
+  };
+
+  disabled = isPyPy;
+  buildInputs = [ requests ];
+  meta = {
+    description = "FTP Transport adapter for Requests";
+    homepage = http://github.com/Lukasa/requests-ftp;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fec2e3fd4932..7033c2ea71a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11702,6 +11702,14 @@ in {
     blas = pkgs.openblasCompat;
   };
 
+  auquantoolbox = callPackage ../development/python-modules/auquantoolbox { };
+
+  pandas-datareader = callPackage ../development/python-modules/pandas-datareader {  };
+
+  requests-ftp = callPackage ../development/python-modules/requests-ftp {  };
+
+  requests-file = callPackage ../development/python-modules/requests-file {  };
+
   numpydoc = buildPythonPackage rec {
     pname = "numpydoc";
     name = "${pname}-${version}";
