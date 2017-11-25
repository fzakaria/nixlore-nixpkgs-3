From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.pdfrw: init at 0.4
Date: Sat, 25 Nov 2017 23:51:34 +0000
Message-ID: <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
In-Reply-To: <32053@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053/commits/6243fad1c2f31aaae455cd717a7b99808f3fe98c
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdfrw/default.nix          | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdfrw/default.nix

diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
new file mode 100644
index 000000000000..c1d4962a9190
--- /dev/null
+++ b/pkgs/development/python-modules/pdfrw/default.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  isPyPy,
+  pytest,
+  unittest2,
+  reportlab,
+  pycrypto,
+  zlib
+}:
+
+let
+
+  static_pdfs = fetchFromGitHub {
+    name = "static_pdfs";
+    owner = "pmaupin";
+    repo = "static_pdfs";
+    rev = "d646009a0e3e71daf13a52ab1029e2230920ebf4";
+    sha256 = "03wff6f73gd4z4wy1yx8b10bqr5gzs2drnzpkjbr767m5b6i62az";
+  };
+
+in
+
+buildPythonPackage rec {
+  pname = "pdfrw";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x1yp63lg3jxpg9igw8lh5rc51q353ifsa1bailb4qb51r54kh0d";
+  };
+
+  postPatch = ''
+    # expected.txt needed, otherwise it'l complain
+    touch expected.txt
+    substituteInPlace tests/update_expected.py \
+      --replace "print src" "print (src)" \
+      --replace 'print "OK"' 'print ("OK")' \
+      --replace "print count, goodcount" "print (count, goodcount)"
+    substituteInPlace tests/test_examples.py \
+      --replace "import expected" "from . import expected"
+    substituteInPlace tests/test_roundtrip.py \
+      --replace "import expected" "from . import expected"
+  '';
+
+  checkInputs = [ pytest unittest2 ];
+
+  checkPhase = ''
+    # Copy over the test pdfs and stuff to the building directory
+    cp -r ${static_pdfs}/* "./tests/static_pdfs"
+    PYTHONPATH="$PYTHONPATH:tests" py.test tests
+  '';
+
+  propagatedBuildInputs = [
+    reportlab
+    pycrypto
+    zlib
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/pmaupin/pdfrw;
+    description = "Python library and utility that reads and writes PDF files.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hyper_ch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da0f2f49f0a9..84998126b97d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14412,6 +14412,8 @@ in {
     };
   };
 
+  pdfrw = callPackage ../development/python-modules/pdfrw { };
+
   pg8000 = buildPythonPackage rec {
     name = "pg8000-1.10.1";
 
