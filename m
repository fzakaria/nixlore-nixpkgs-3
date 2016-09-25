From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix use buildPythonPackage in python-packages.nix
Date: Sun, 25 Sep 2016 19:30:34 +0000
Message-ID: <18958.patch.30e3cfade42c@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/30e3cfade42c612ffcbb9bdf5c742417aae85aeb
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsbeautifier/default.nix   | 25 -------------
 pkgs/top-level/python-packages.nix            | 37 +++++++++++++++++--
 2 files changed, 34 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jsbeautifier/default.nix

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
deleted file mode 100644
index 166b9f1010ca..000000000000
--- a/pkgs/development/python-modules/jsbeautifier/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, python, wrapPython, pytest }:
-
-stdenv.mkDerivation rec {
-  name = "jsbeautifier-1.6.4";
-  src = fetchurl {
-    url = "https://pypi.python.org/packages/e4/76/dcc8f0d76253763fb6d7035be31cb7be5f185d2877faa96759be40ef5e55/${name}.tar.gz";
-    sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
-  };
-
-  buildInputs = [ python wrapPython pytest ];
-
-  installPhase = ''
-      dst=$out/${python.sitePackages}
-      mkdir -p $dst
-      export PYTHONPATH="$dst:$PYTHONPATH"
-      ${python.interpreter} setup.py install --prefix=$out
-      wrapPythonPrograms
-  '';
-
-  meta = {
-    homepage    = "http://jsbeautifier.org";
-    description = "JavaScript unobfuscator and beautifier.";
-    license     = stdenv.lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b3967804b2d..9ed81d279360 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -196,8 +196,6 @@ in modules // {
     hdf5 = pkgs.hdf5-mpi;
   };
 
-  jsbeautifier = callPackage ../development/python-modules/jsbeautifier { };
-
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
   };
@@ -1409,7 +1407,7 @@ in modules // {
       maintainers = with maintainers; [ abbradar ];
     };
   };
-
+  
   awscli = buildPythonPackage rec {
     name = "awscli-${version}";
     version = "1.10.51";
@@ -7319,6 +7317,39 @@ in modules // {
     };
   };
 
+  editorconfig = buildPythonPackage rec {
+    name = "editorconfig";
+
+    src = pkgs.fetchgit {
+      url = "https://github.com/editorconfig/editorconfig-core-py.git";
+      rev = "582fbd04f9b31eb518afda56e2fc5378d24a07d6";
+      sha256 = "0gapdrnw6wc75vq867ki2vhsynqn82jb80knf1d704db99cgbnjb";
+    };
+
+    meta = {
+      homepage = "http://editorconfig.org";
+      description = "EditorConfig File Locator and Interpreter for Python";
+      license = stdenv.lib.licenses.psfl;
+    };
+  };
+  
+  jsbeautifier = buildPythonApplication rec {
+    name = "jsbeautifier-1.6.4";
+
+    buildInputs = with self; [ editorconfig pytest six ];
+    
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/e4/76/dcc8f0d76253763fb6d7035be31cb7be5f185d2877faa96759be40ef5e55/${name}.tar.gz";
+      sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
+    };
+
+    meta = {
+      homepage    = "http://jsbeautifier.org";
+      description = "JavaScript unobfuscator and beautifier.";
+      license     = stdenv.lib.licenses.mit;
+    };
+  };
+  
   jsonpatch = buildPythonPackage rec {
     name = "jsonpatch-1.11";
 
