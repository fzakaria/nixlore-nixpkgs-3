From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] py_scrypt: use instead of ltc_scrypt
Date: Tue, 09 Jan 2018 16:04:33 +0000
Message-ID: <33653.patch.01c80fe9bb3e@nixpkgs.nixlore.dev>
In-Reply-To: <33653@nixpkgs.nixlore.dev>
References: <33653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33653/commits/01c80fe9bb3eb030eb462ea81e0e0696d1b60bfe
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ltc_scrypt/default.nix     | 22 ----------------
 .../python-modules/py_scrypt/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 27 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ltc_scrypt/default.nix
 create mode 100644 pkgs/development/python-modules/py_scrypt/default.nix

diff --git a/pkgs/development/python-modules/ltc_scrypt/default.nix b/pkgs/development/python-modules/ltc_scrypt/default.nix
deleted file mode 100644
index 273571c66e1f..000000000000
--- a/pkgs/development/python-modules/ltc_scrypt/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-}:
-
-buildPythonPackage rec {
-  pname = "ltc_scrypt";
-  version = "1.0";
-  name = "${pname}-${version}";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1h90hh3iw4i7zs7jgskdjlk8gi97b3v2zqsxdfwdvhrrnhpvv856";
-  };
-
-  meta = with stdenv.lib; {
-    description = "Bindings for scrypt proof of work used by Litecoin";
-    homepage = https://pypi.python.org/pypi/ltc_scrypt;
-    maintainers = with maintainers; [ asymmetric ];
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/development/python-modules/py_scrypt/default.nix b/pkgs/development/python-modules/py_scrypt/default.nix
new file mode 100644
index 000000000000..bf6300b84119
--- /dev/null
+++ b/pkgs/development/python-modules/py_scrypt/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, openssl
+}:
+
+buildPythonPackage rec {
+  pname = "scrypt";
+  version = "0.8.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0830r3q8f8mc4738ngcvwhv9kih5c6zf87mzkdifzf2h6kss99fl";
+  };
+
+  buildInputs = [ openssl ];
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Bindings for scrypt key derivation function library";
+    homepage = https://pypi.python.org/pypi/scrypt;
+    maintainers = with maintainers; [ asymmetric ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47563ac163b3..06f83371509c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9992,7 +9992,7 @@ in {
     };
   });
 
-  ltc_scrypt = callPackage ../development/python-modules/ltc_scrypt/default.nix { };
+  py_scrypt = callPackage ../development/python-modules/py_scrypt/default.nix { };
 
   python_magic = buildPythonPackage rec {
     name = "python-magic-0.4.10";
