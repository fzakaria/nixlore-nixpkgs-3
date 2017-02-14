From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Make lesscpy a regular derivation
Date: Tue, 14 Feb 2017 12:27:27 +0000
Message-ID: <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789/commits/d013f7f5b777a40477f6b1809b8a527a7c4c67b5
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/lesscpy/default.nix | 23 +++++++++++++++++++
 .../python-modules/lesscpy/default.nix        | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/compilers/lesscpy/default.nix
 delete mode 100644 pkgs/development/python-modules/lesscpy/default.nix

diff --git a/pkgs/development/compilers/lesscpy/default.nix b/pkgs/development/compilers/lesscpy/default.nix
new file mode 100644
index 000000000000..ebb95398b283
--- /dev/null
+++ b/pkgs/development/compilers/lesscpy/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonApplication, fetchPypi, pytest, ply, six }:
+
+buildPythonApplication rec {
+  pname   = "lesscpy";
+  version = "0.13.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bbjag13kawnjdn7q4flfrkd0a21rgn9ycfqsgfdmg658jsx1ipk";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ ply six ];
+
+  doCheck = false; # Really weird test failures (`nix-build-python2.css not found`)
+
+  meta = with stdenv.lib; {
+    description = "Python LESS Compiler";
+    homepage    = https://github.com/lesscpy/lesscpy;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ e-user ];
+  };
+}
diff --git a/pkgs/development/python-modules/lesscpy/default.nix b/pkgs/development/python-modules/lesscpy/default.nix
deleted file mode 100644
index 8c9de6a84399..000000000000
--- a/pkgs/development/python-modules/lesscpy/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest, ply, six }:
-
-buildPythonPackage rec {
-  pname   = "lesscpy";
-  version = "0.13.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1bbjag13kawnjdn7q4flfrkd0a21rgn9ycfqsgfdmg658jsx1ipk";
-  };
-
-  checkInputs = [ pytest ];
-  propagatedBuildInputs = [ ply six ];
-
-  doCheck = false; # Really weird test failures (`nix-build-python2.css not found`)
-
-  meta = with stdenv.lib; {
-    description = "Python LESS Compiler";
-    homepage    = https://github.com/lesscpy/lesscpy;
-    license     = licenses.mit;
-    maintainers = with maintainers; [ e-user ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0385fa84a0ff..f718dd817ff6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3918,7 +3918,7 @@ in
 
   lf = callPackage ../tools/misc/lf {};
 
-  lesscpy = pythonPackages.lesscpy;
+  lesscpy = callPackage ../development/compilers/lesscpy { };
 
   lhasa = callPackage ../tools/compression/lhasa {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 359259cbb99d..c970df713301 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5528,8 +5528,6 @@ in {
 
   pki-core = callPackage ../development/python-modules/pki-core { };
 
-  lesscpy = callPackage ../development/python-modules/lesscpy { };
-
   yubico = callPackage ../development/python-modules/yubico { };
 
 });
