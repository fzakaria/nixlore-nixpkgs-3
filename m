From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] pythonPackages.pyparser: init at 1.0
Date: Sun, 17 Dec 2017 14:34:46 +0000
Message-ID: <32760.patch.3a5a602623c6@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/3a5a602623c63db22431dcac4502305722a52577
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyparser/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyparser/default.nix

diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
new file mode 100644
index 000000000000..5d5f7ca595c2
--- /dev/null
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -0,0 +1,59 @@
+{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, python3Packages }:
+
+let
+  # pyparser only builds with parse == 1.6.5
+  parse = buildPythonPackage rec {
+    pname = "parse";
+    version = "1.6.5";
+    name = "${pname}-${version}";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "0wiskj9i2lr52mfm4hzy2hpw1pv3li1p91y2a9dxw3kbp9a52m69";
+    };
+
+    patches = [
+      (fetchpatch {
+        name = "python-3.5-tests-compat.patch";
+        url = "https://github.com/r1chardj0n3s/parse/pull/34.patch";
+        sha256 = "16iicgkf3lwivmdnp3xkq4n87wjmr3nb77z8mwz67b7by9nnp3jg";
+      })
+    ];
+
+    checkPhase = ''
+      ${python.interpreter} test_parse.py
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = https://github.com/r1chardj0n3s/parse;
+      description = "parse() is the opposite of format()";
+      license = licenses.bsdOriginal;
+      maintainers = with maintainers; [ alunduil ];
+    };
+  };
+in
+buildPythonPackage rec {
+  pname = "pyparser";
+  version = "1.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x8jp48kzxav3l1il5xz61hyxbs4q6f24ifmvz554afxmcnnxdyi";
+  };
+
+  buildInputs = with python3Packages; [
+    parse
+  ];
+
+  doCheck = false; # ImportError: No module named tests
+
+  meta = {
+    homepage    = "http://bitbucket.org/rw_grim/pyparser";
+    description = "A collection of classes to make it easier to parse text data in a pythonic way";
+    license     = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f03c2cb7d4b..59accf943d92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14300,6 +14300,8 @@ in {
 
   pyocr = callPackage ../development/python-modules/pyocr { };
 
+  pyparser = callPackage ../development/python-modules/pyparser { };
+
   pyparsing = callPackage ../development/python-modules/pyparsing { };
 
   pyparted = buildPythonPackage rec {
