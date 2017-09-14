From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mwlib: fix build using older odfpy
Date: Thu, 14 Sep 2017 09:15:56 +0000
Message-ID: <29361.patch.8cb696fa90a4@nixpkgs.nixlore.dev>
In-Reply-To: <29361@nixpkgs.nixlore.dev>
References: <29361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29361/commits/8cb696fa90a4ef64dc036010ba46482703e9a7e4
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mwlib/default.nix          | 80 +++++++++++++++++++
 .../python-modules/odfpy/0.9.6.nix            | 23 ++++++
 pkgs/top-level/python-packages.nix            | 55 +------------
 3 files changed, 104 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/python-modules/mwlib/default.nix
 create mode 100644 pkgs/development/python-modules/odfpy/0.9.6.nix

diff --git a/pkgs/development/python-modules/mwlib/default.nix b/pkgs/development/python-modules/mwlib/default.nix
new file mode 100644
index 000000000000..4f000b477e69
--- /dev/null
+++ b/pkgs/development/python-modules/mwlib/default.nix
@@ -0,0 +1,80 @@
+{ stdenv, buildPythonPackage, fetchurl, fetchPypi, isPy3k, apipkg, bottle, gevent
+, lxml, pillow, py, pyPdf, qserve, roman, simplejson, sqlite3dbm, timelib, pytest }:
+
+let
+  pyparsing = buildPythonPackage rec {
+    pname = "pyparsing";
+    version = "1.5.7";
+    name  = "${pname}-${version}";
+    disabled = isPy3k;
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "17z7ws076z977sclj628fvwrp8y9j2rvdjcsq42v129n1gwi8vk4";
+    };
+    meta = with stdenv.lib; {
+      homepage = http://pyparsing.wikispaces.com/;
+      description = "An alternative approach to creating and executing simple grammars, vs. the traditional lex/yacc approach, or the use of regular expressions";
+    };
+  };
+  odfpy = buildPythonPackage rec {
+    pname = "odfpy";
+    version = "0.9.6";
+    disabled = isPy3k;
+    name  = "${pname}-${version}";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "14880cb34kidqhr4svp374dwcsk5mmlzwi8asxvyvmycy5lzjn74";
+    };
+    doCheck = false;
+    meta = with stdenv.lib; {
+      description = "Python API and tools to manipulate OpenDocument files";
+      homepage = "https://joinup.ec.europa.eu/software/odfpy/home";
+      license = lib.licenses.asl20;
+    };
+  };
+in buildPythonPackage rec {
+  pname = "mwlib";
+  version = "0.15.15";
+  name  = "${pname}-${version}";
+  disabled = isPy3k;
+
+  src = fetchurl {
+    url = "http://pypi.pediapress.com/packages/mirror/${name}.tar.gz";
+    sha256 = "1dnmnkc21zdfaypskbpvkwl0wpkpn0nagj1fc338w64mbxrk8ny7";
+  };
+
+
+  propagatedBuildInputs = [
+      apipkg
+      bottle
+      gevent
+      lxml
+      odfpy
+      pillow
+      py
+      pyPdf
+      pyparsing
+      qserve
+      roman
+      simplejson
+      sqlite3dbm
+      timelib
+  ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test
+  '';
+
+  # Tests are in build directory but we need extension modules that are in $out
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Library for parsing MediaWiki articles and converting them to different output formats";
+    homepage = "http://pediapress.com/code/";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/odfpy/0.9.6.nix b/pkgs/development/python-modules/odfpy/0.9.6.nix
new file mode 100644
index 000000000000..1e2bf160fec8
--- /dev/null
+++ b/pkgs/development/python-modules/odfpy/0.9.6.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "odfpy";
+  version = "0.9.6";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "14880cb34kidqhr4svp374dwcsk5mmlzwi8asxvyvmycy5lzjn74";
+  };
+
+  doCheck = false;
+
+  meta = {
+    description = "Python API and tools to manipulate OpenDocument files";
+    homepage = "https://joinup.ec.europa.eu/software/odfpy/home";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9edf6571a527..094db224e867 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6872,61 +6872,8 @@ in {
     };
   };
 
-  mwlib = let
-    pyparsing = buildPythonPackage rec {
-      name = "pyparsing-1.5.7";
-      disabled = isPy3k;
-
-      src = pkgs.fetchurl {
-        url = "mirror://pypi/p/pyparsing/${name}.tar.gz";
-        sha256 = "646e14f90b3689b005c19ac9b6b390c9a39bf976481849993e277d7380e6e79f";
-      };
-      meta = {
-        homepage = http://pyparsing.wikispaces.com/;
-        description = "An alternative approach to creating and executing simple grammars, vs. the traditional lex/yacc approach, or the use of regular expressions";
-      };
-    };
-  in buildPythonPackage rec {
-    version = "0.15.15";
-    name = "mwlib-${version}";
-
-    src = pkgs.fetchurl {
-      url = "http://pypi.pediapress.com/packages/mirror/${name}.tar.gz";
-      sha256 = "1dnmnkc21zdfaypskbpvkwl0wpkpn0nagj1fc338w64mbxrk8ny7";
-    };
-
-    propagatedBuildInputs = with self; [
-        apipkg
-        bottle
-        gevent
-        lxml
-        odfpy
-        pillow
-        py
-        pyPdf
-        pyparsing
-        qserve
-        roman
-        simplejson
-        sqlite3dbm
-        timelib
-    ];
-
-    checkInputs = with self; [ pytest ];
+  mwlib = callPackage ../development/python-modules/mwlib {};
 
-    checkPhase = ''
-      py.test
-    '';
-
-    # Tests are in build directory but we need extension modules that are in $out
-    doCheck = false;
-
-    meta = {
-      description = "Library for parsing MediaWiki articles and converting them to different output formats";
-      homepage = "http://pediapress.com/code/";
-      license = licenses.bsd3;
-    };
-  };
 
   mwlib-ext = buildPythonPackage rec {
     version = "0.13.2";
