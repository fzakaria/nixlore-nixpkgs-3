From: "Pallav Agarwal" <pallavagarwal07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add licenses to modules
Date: Fri, 12 Jan 2018 13:21:50 +0000
Message-ID: <33782.patch.e6e5e2315479@nixpkgs.nixlore.dev>
In-Reply-To: <33782@nixpkgs.nixlore.dev>
References: <33782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33782/commits/e6e5e231547906394f7b5ff86c0bb8c3e3da074e
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auquantoolbox/default.nix | 6 +++---
 .../python-modules/pandas-datareader/default.nix          | 7 ++++---
 pkgs/development/python-modules/requests-file/default.nix | 8 ++++----
 pkgs/development/python-modules/requests-ftp/default.nix  | 8 ++++----
 4 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/auquantoolbox/default.nix b/pkgs/development/python-modules/auquantoolbox/default.nix
index 5c73e2cd7fb5..31c7490c152e 100644
--- a/pkgs/development/python-modules/auquantoolbox/default.nix
+++ b/pkgs/development/python-modules/auquantoolbox/default.nix
@@ -1,10 +1,9 @@
-{lib, fetchPypi, python, buildPythonPackage, isPy27, requests, pandas,
-numpy, pandas-datareader, requests-file, requests-ftp, plotly }:
+{ stdenv, lib, fetchPypi, python, buildPythonPackage, requests, pandas, numpy,
+pandas-datareader, requests-file, requests-ftp, plotly }:
 
 buildPythonPackage rec {
   pname = "auquan_toolbox";
   version = "2.0.8";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
@@ -19,5 +18,6 @@ buildPythonPackage rec {
   meta = {
     description = "Auquan Toolbox for developing strategies and backtesting.";
     homepage = http://toolbox.auquan.com/;
+    license = stdenv.lib.licenses.apache_2_0;
   };
 }
diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
index 920ae1f34479..fc77db66135c 100644
--- a/pkgs/development/python-modules/pandas-datareader/default.nix
+++ b/pkgs/development/python-modules/pandas-datareader/default.nix
@@ -1,11 +1,10 @@
-{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, pandas, requests,
+{ stdenv, lib, fetchPypi, python, buildPythonPackage, pandas, requests,
 requests-ftp, requests-file, python-dateutil, pytz, numpy, urllib3, idna,
 chardet, certifi, six }:
 
 buildPythonPackage rec {
   pname = "pandas-datareader";
   version = "0.5.0";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
@@ -13,14 +12,16 @@ buildPythonPackage rec {
     sha256 = "1j8qzzpnk8h8annyz5a3iwx2yzw007i75fk9b0rz93151i4cl8vm";
   };
 
-  disabled = isPyPy;
   propagatedBuildInputs = [
     pandas requests requests-ftp requests-file python-dateutil
     pytz numpy urllib3 idna chardet certifi six
   ];
+
+  # The test fails with `ImportError: No module named tests`.
   doCheck = false;
   meta = {
     description = "Remote data access for pandas.";
     homepage = https://github.com/pydata/pandas-datareader;
+    license = stdenv.lib.licenses.bsd;
   };
 }
diff --git a/pkgs/development/python-modules/requests-file/default.nix b/pkgs/development/python-modules/requests-file/default.nix
index a50b589179b1..01a4102990cc 100644
--- a/pkgs/development/python-modules/requests-file/default.nix
+++ b/pkgs/development/python-modules/requests-file/default.nix
@@ -1,9 +1,8 @@
-{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, requests }:
+{ stdenv, lib, fetchPypi, python, buildPythonPackage, requests }:
 
 buildPythonPackage rec {
   pname = "requests-file";
   version = "1.4.3";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
@@ -11,10 +10,11 @@ buildPythonPackage rec {
     sha256 = "1yp2jaxg3v86pia0q512dg3hz6s9y5vzdivsgrba1kds05ial14g";
   };
 
-  disabled = isPyPy;
-  buildInputs = [ requests ];
+  propagatedBuildInputs = [ requests ];
+
   meta = {
     description = "File Transport Adapter for Requests";
     homepage = http://github.com/dashea/requests-file;
+    license = stdenv.lib.licenses.apache_2_0;
   };
 }
diff --git a/pkgs/development/python-modules/requests-ftp/default.nix b/pkgs/development/python-modules/requests-ftp/default.nix
index c4d7d3b0c8da..914de3d1817a 100644
--- a/pkgs/development/python-modules/requests-ftp/default.nix
+++ b/pkgs/development/python-modules/requests-ftp/default.nix
@@ -1,9 +1,8 @@
-{lib, fetchPypi, python, buildPythonPackage, isPy27, isPyPy, requests }:
+{ stdenv, lib, fetchPypi, python, buildPythonPackage, requests }:
 
 buildPythonPackage rec {
   pname = "requests-ftp";
   version = "0.3.1";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
@@ -11,10 +10,11 @@ buildPythonPackage rec {
     sha256 = "0yh5v21v36dsjsgv4y9dx4mmz35741l5jf6pbq9w19d8rfsww13m";
   };
 
-  disabled = isPyPy;
-  buildInputs = [ requests ];
+  propagatedBuildInputs = [ requests ];
+
   meta = {
     description = "FTP Transport adapter for Requests";
     homepage = http://github.com/Lukasa/requests-ftp;
+    license = stdenv.lib.licenses.apache_2_0;
   };
 }
