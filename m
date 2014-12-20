From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] works but gmpy not using deps
Date: Sat, 20 Dec 2014 21:44:43 +0000
Message-ID: <5418.patch.c2b4cc8894a3@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/c2b4cc8894a3a10a887395d85bdf0e996019f1c2
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tribler/default.nix        | 20 +++++++++++++------
 .../python-modules/gmpy/default.nix           | 19 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++-
 3 files changed, 35 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/gmpy/default.nix

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 33115fd43339..75869db5646e 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, makeWrapper, nettools
+{ stdenv, fetchgit, libtorrentRasterbar, pythonPackages, makeWrapper, nettools
 , enablePlayer ? false, vlc ? null }:
 
 let ver = "6.4.0"; in
@@ -6,19 +6,27 @@ let ver = "6.4.0"; in
 stdenv.mkDerivation {
   name = "tribler-${ver}";
 
-  src = fetchurl {
-    url = "https://github.com/Tribler/tribler/archive/v${ver}.tar.gz";
-    sha256 = "03wsdlx4hnpc6ryxy872rkf9vhgzasgil9801l1p9ar0swdcyqrz";
+  src = fetchgit {
+    url = "git://github.com/Tribler/tribler";
+    rev = "v${ver}";
+    sha256 = "c21fe700942df96e2f45f950d2800251e525664f0d5c39bf977a6c24499ec219";
+    fetchSubmodules = true;
   };
 
-  buildInputs = [ pythonPackages.python pythonPackages.wrapPython makeWrapper ];
+  buildInputs =
+    [ pythonPackages.python pythonPackages.wrapPython makeWrapper ];
 
   pythonPath =
     [ pythonPackages.wxPython pythonPackages.curses pythonPackages.apsw
       pythonPackages.setuptools pythonPackages.m2crypto pythonPackages.sqlite3
-      pythonPackages.twisted pytonPackages.dispersy
+      pythonPackages.twisted libtorrentRasterbar pythonPackages.pil pythonPackages.pyasn1
+      pythonPackages.pycrypto pythonPackages.requests pythonPackages.netifaces
+      pythonPackages.gmpy
     ];
 
+  propogatedBuildInputs =
+    [ pythonPackages.netifaces ];
+
   installPhase =
     ''
       #substituteInPlace Tribler/Core/NATFirewall/guessip.py \
diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
new file mode 100644
index 000000000000..40b75884ffe8
--- /dev/null
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, python, buildPythonPackage, gmp, mpfr, mpc }:
+
+buildPythonPackage rec {
+  name = "gmpy2-${ver}";
+  ver = "2.0.4";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/g/gmpy2/${name}.zip";
+    sha256 = "1kxypdbg77lbkvs0lx018jk88s7rc49z0xg5pkd0m5knv1snxc62";
+  };
+
+  propagatedBuildInputs =  [ gmp mpfr mpc ];
+
+  meta = {
+    homepage = "http://www.gmpy.org/";
+    description = "gmpy is a C-coded Python extension module that provides fast multiprecision arithmetic to Python";
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f77b5065b63d..a1889e0cd40c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2644,6 +2644,8 @@ let
     propagatedBuildInputs = with self; [ gflags iso8601 ipaddr httplib2 google_apputils google_api_python_client ];
   };
 
+  gmpy = callPackage ../development/python-modules/gmpy { };
+
   gnutls = buildPythonPackage rec {
     name = "python-gnutls";
     src = pkgs.fetchurl {
@@ -5022,7 +5024,6 @@ let
     };
   });
 
-
   limnoria = buildPythonPackage (rec {
     name = "limnoria-20130327";
 
