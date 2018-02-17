From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Move new python libraries into python-modules, minor cleanups.
Date: Sat, 17 Feb 2018 20:26:19 +0000
Message-ID: <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/42b1577435a5d92ed04e2f5c5ef91bba7d5a74a4
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peewee/default.nix         | 23 +++++++
 .../python-modules/pypng/default.nix          | 20 ++++++
 .../python-modules/pyqrcode/default.nix       | 21 +++++++
 .../python-modules/wsgiref/default.nix        | 20 ++++++
 pkgs/top-level/python-packages.nix            | 63 ++-----------------
 5 files changed, 88 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/development/python-modules/peewee/default.nix
 create mode 100644 pkgs/development/python-modules/pypng/default.nix
 create mode 100644 pkgs/development/python-modules/pyqrcode/default.nix
 create mode 100644 pkgs/development/python-modules/wsgiref/default.nix

diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
new file mode 100644
index 000000000000..daccb0c277a7
--- /dev/null
+++ b/pkgs/development/python-modules/peewee/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "peewee";
+  version ="2.8.8";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1l99j1pa6ijxd42xdwgl72w8apa34c03ixw2dcmfdkcfrz4s2wj5";
+  };
+
+  # Tries and fails to pull in pytest-mock
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = https://github.com/coleifer/peewee;
+    license = licenses.mit;
+    description = "a small, expressive orm";
+  };
+}
+
diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
new file mode 100644
index 000000000000..e0663e1181a7
--- /dev/null
+++ b/pkgs/development/python-modules/pypng/default.nix
@@ -0,0 +1,20 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fetchurl
+}:
+
+buildPythonPackage rec {
+  pname = "pypng";
+  version = "0.0.18";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cnrxh7m5vcv502fq7rfms0z5w50lyayrarxrgi8fccy64316nlq";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/drj11/pypng";
+    license = licenses.mit;
+    description = "Pure Python PNG image encoder/decoder";
+  };
+}
diff --git a/pkgs/development/python-modules/pyqrcode/default.nix b/pkgs/development/python-modules/pyqrcode/default.nix
new file mode 100644
index 000000000000..5b7f8ff48375
--- /dev/null
+++ b/pkgs/development/python-modules/pyqrcode/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "PyQRCode";
+  version = "1.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
+  };
+
+  meta = {
+    description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
+    home = "https://pypi.python.org/pypi/PyQRCode/";
+    license = "bsd";
+  };
+}
+
diff --git a/pkgs/development/python-modules/wsgiref/default.nix b/pkgs/development/python-modules/wsgiref/default.nix
new file mode 100644
index 000000000000..7e6f74a24ea3
--- /dev/null
+++ b/pkgs/development/python-modules/wsgiref/default.nix
@@ -0,0 +1,20 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "wsgiref";
+  version = "0.1.2";
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip"; # Oddly, the .tar.gz gives a 404.
+    sha256 = "0y8fyjmpq7vwwm4x732w97qbkw78rjwal5409k04cw4m03411rn7";
+  };
+
+  meta = with lib; {
+    homepage = https://pypi.python.org/pypi/wsgiref;
+    license = "PSF or ZPL";
+    description = "WSGI (PEP 333) Reference Library";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28fdd3386495..88004379d23a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5897,22 +5897,7 @@ in {
     };
   };
 
-  peewee = buildPythonPackage rec {
-    name = "peewee-2.8.8";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/peewee/${name}.tar.gz";
-      sha256 = "1l99j1pa6ijxd42xdwgl72w8apa34c03ixw2dcmfdkcfrz4s2wj5";
-    };
-
-    # Tries and fails to pull in pytest-mock
-    doCheck = false;
-
-    meta = with pkgs.stdenv.lib; {
-      homepage = https://github.com/coleifer/peewee;
-      license = licenses.mit;
-      description = "a small, expressive orm";
-    };
-  };
+  peewee = callPackage ../development/python-modules/peewee { };
 
   peppercorn = buildPythonPackage rec {
     name = "peppercorn-0.5";
@@ -6118,19 +6103,7 @@ in {
 
   pyphen = callPackage ../development/python-modules/pyphen {};
 
-  pypng = buildPythonPackage rec {
-    name = "pypng-0.0.18";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pypng/${name}.tar.gz";
-      sha256 = "0cnrxh7m5vcv502fq7rfms0z5w50lyayrarxrgi8fccy64316nlq";
-    };
-
-    meta = with pkgs.stdenv.lib; {
-      homepage = "https://github.com/drj11/pypng";
-      license = licenses.mit;
-      description = "Pure Python PNG image encoder/decoder";
-    };
-  };
+  pypng = callPackage ../development/python-modules/pypng {};
 
   pypoppler = buildPythonPackage rec {
     name = "pypoppler-${version}";
@@ -16272,23 +16245,7 @@ in {
       };
     in if isPy3k then py3 else py2;
 
-  pyqrcode = buildPythonPackage rec {
-    name = "${pname}-${version}";
-    pname = "PyQRCode";
-    version = "1.2.1";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
-    };
-
-    meta = {
-      description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
-      home = "https://pypi.python.org/pypi/PyQRCode/";
-      license = "bsd";
-    };
-  };
-
+  pyqrcode = callPackage ../development/python-modules/pyqrcode { };
 
   pythondaemon = buildPythonPackage rec {
     name = "python-daemon-${version}";
@@ -18289,19 +18246,7 @@ EOF
 
   magic-wormhole = callPackage ../development/python-modules/magic-wormhole { };
 
-  wsgiref = buildPythonPackage rec {
-    name = "wsgiref-0.1.2";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/w/wsgiref/${name}.zip";
-      sha256 = "0y8fyjmpq7vwwm4x732w97qbkw78rjwal5409k04cw4m03411rn7";
-    };
-
-    meta = with pkgs.stdenv.lib; {
-      homepage = https://pypi.python.org/pypi/wsgiref;
-      license = "PSF or ZPL";
-      description = "WSGI (PEP 333) Reference Library";
-    };
-  };
+  wsgiref = callPackage ../development/python-modules/wsgiref { };
 
   wsgiproxy2 = buildPythonPackage rec {
     name = "WSGIProxy2-0.4.2";
