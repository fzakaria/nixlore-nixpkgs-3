From: "Pallav Agarwal" <pallavagarwal07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Reorder entries in top-level file
Date: Fri, 12 Jan 2018 13:21:51 +0000
Message-ID: <33782.patch.7baa07a15e1d@nixpkgs.nixlore.dev>
In-Reply-To: <33782@nixpkgs.nixlore.dev>
References: <33782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33782/commits/7baa07a15e1dce814e152d7ffe6e2782c5d7a522
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auquantoolbox/default.nix     |  2 +-
 .../python-modules/requests-file/default.nix     |  2 +-
 .../python-modules/requests-ftp/default.nix      |  2 +-
 pkgs/top-level/python-packages.nix               | 16 ++++++++--------
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/auquantoolbox/default.nix b/pkgs/development/python-modules/auquantoolbox/default.nix
index 31c7490c152e..a6254aca9d4b 100644
--- a/pkgs/development/python-modules/auquantoolbox/default.nix
+++ b/pkgs/development/python-modules/auquantoolbox/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
   meta = {
     description = "Auquan Toolbox for developing strategies and backtesting.";
     homepage = http://toolbox.auquan.com/;
-    license = stdenv.lib.licenses.apache_2_0;
+    license = stdenv.lib.licenses.asl20;
   };
 }
diff --git a/pkgs/development/python-modules/requests-file/default.nix b/pkgs/development/python-modules/requests-file/default.nix
index 01a4102990cc..7313a82f7d44 100644
--- a/pkgs/development/python-modules/requests-file/default.nix
+++ b/pkgs/development/python-modules/requests-file/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
   meta = {
     description = "File Transport Adapter for Requests";
     homepage = http://github.com/dashea/requests-file;
-    license = stdenv.lib.licenses.apache_2_0;
+    license = stdenv.lib.licenses.asl20;
   };
 }
diff --git a/pkgs/development/python-modules/requests-ftp/default.nix b/pkgs/development/python-modules/requests-ftp/default.nix
index 914de3d1817a..9a5e395082a7 100644
--- a/pkgs/development/python-modules/requests-ftp/default.nix
+++ b/pkgs/development/python-modules/requests-ftp/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
   meta = {
     description = "FTP Transport adapter for Requests";
     homepage = http://github.com/Lukasa/requests-ftp;
-    license = stdenv.lib.licenses.apache_2_0;
+    license = stdenv.lib.licenses.asl20;
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7033c2ea71a4..9642878c5306 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -171,6 +171,8 @@ in {
     inherit (pkgs) augeas;
   };
 
+  auquantoolbox = callPackage ../development/python-modules/auquantoolbox { };
+
   automat = callPackage ../development/python-modules/automat { };
 
   aws-xray-sdk = callPackage ../development/python-modules/aws-xray-sdk { };
@@ -11702,14 +11704,6 @@ in {
     blas = pkgs.openblasCompat;
   };
 
-  auquantoolbox = callPackage ../development/python-modules/auquantoolbox { };
-
-  pandas-datareader = callPackage ../development/python-modules/pandas-datareader {  };
-
-  requests-ftp = callPackage ../development/python-modules/requests-ftp {  };
-
-  requests-file = callPackage ../development/python-modules/requests-file {  };
-
   numpydoc = buildPythonPackage rec {
     pname = "numpydoc";
     name = "${pname}-${version}";
@@ -12470,6 +12464,8 @@ in {
 
   pandas_0_17_1 = callPackage ../development/python-modules/pandas/0.17.1.nix { };
 
+  pandas-datareader = callPackage ../development/python-modules/pandas-datareader {  };
+
   xlrd = buildPythonPackage rec {
     name = "xlrd-${version}";
 
@@ -15327,6 +15323,10 @@ in {
 
   requestsexceptions = callPackage ../development/python-modules/requestsexceptions {};
 
+  requests-file = callPackage ../development/python-modules/requests-file {  };
+
+  requests-ftp = callPackage ../development/python-modules/requests-ftp {  };
+
   requests_ntlm = callPackage ../development/python-modules/requests_ntlm { };
 
   requests_oauthlib = callPackage ../development/python-modules/requests-oauthlib { };
