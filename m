From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] experiment with making the bootstrapped pip use wheels in the pythonpath
Date: Sun, 29 Jan 2017 16:52:04 +0000
Message-ID: <22273.patch.3d40d2fb88d5@nixpkgs.nixlore.dev>
In-Reply-To: <22273@nixpkgs.nixlore.dev>
References: <22273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22273/commits/3d40d2fb88d5672960fa8355fdbc733d9c47b166
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrapped-pip/default.nix              | 49 +++++++++----------
 pkgs/top-level/python-packages.nix            | 12 +++--
 2 files changed, 31 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 7c992921e948..2b7e84b744c9 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -1,42 +1,42 @@
-{ stdenv, python, fetchurl, makeWrapper, unzip }:
+{ stdenv, python, fetchurl, makeWrapper, unzip, fetchUniversalWheel, writeText }:
 
 let
-  wheel_source = fetchurl {
-    url = "https://pypi.python.org/packages/py2.py3/w/wheel/wheel-0.29.0-py2.py3-none-any.whl";
+  wheel_whl = fetchUniversalWheel {
+    name = "wheel-0.29.0";
     sha256 = "ea8033fc9905804e652f75474d33410a07404c1a78dd3c949a66863bd1050ebd";
   };
-  setuptools_source = fetchurl {
-    url = "https://files.pythonhosted.org/packages/b8/cb/b919f52dd81b4b2210d0c5529b6b629a4002e08d49a90183605d1181b10c/setuptools-30.2.0-py2.py3-none-any.whl";
+  setuptools_whl = fetchUniversalWheel {
+    name = "setuptools-30.2.0";
     sha256 = "b7e7b28d6a728ea38953d66e12ef400c3c153c523539f1b3997c5a42f3770ff1";
   };
-  argparse_source = fetchurl {
-    url = "https://pypi.python.org/packages/2.7/a/argparse/argparse-1.4.0-py2.py3-none-any.whl";
+  argparse_whl = fetchUniversalWheel {
+    name = "argparse-1.4.0";
     sha256 = "0533cr5w14da8wdb2q4py6aizvbvsdbk3sj7m1jx9lwznvnlf5n3";
   };
-in stdenv.mkDerivation rec {
-  name = "${python.libPrefix}-bootstrapped-pip-${version}";
-  version = "9.0.1";
 
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/b6/ac/7015eb97dc749283ffdec1c3a88ddb8ae03b8fad0f0e611408f196358da3/pip-9.0.1-py2.py3-none-any.whl";
+  pip_whl = fetchUniversalWheel {
+    name = "pip-9.0.1";
     sha256 = "690b762c0a8460c303c089d5d0be034fb15a5ea2b75bdf565f40421f542fefb0";
   };
 
-  unpackPhase = ''
-    mkdir -p $out/${python.sitePackages}
-    unzip -d $out/${python.sitePackages} $src
-    unzip -d $out/${python.sitePackages} ${setuptools_source}
-    unzip -d $out/${python.sitePackages} ${wheel_source}
-  '' + stdenv.lib.optionalString (python.isPy26 or false) ''
-    unzip -d $out/${python.sitePackages} ${argparse_source}
-  '';
+  inputs = [
+    wheel_whl
+    setuptools_whl
+    pip_whl
+  ] ++ stdenv.lib.optional (python.isPy26 or false) argparse_whl;
 
+  
+in stdenv.mkDerivation rec {
+  name = "${python.libPrefix}-bootstrapped-pip-${version}";
+  version = "9.0.1";
 
+  PYTHONPATH = stdenv.lib.concatStringsSep ":" inputs;
   patchPhase = ''
     mkdir -p $out/bin
   '';
-
-  buildInputs = [ python makeWrapper unzip ];
+  srcs = inputs;
+  unpackPhase = "true";
+  buildInputs = [ python makeWrapper];
 
   installPhase = ''
 
@@ -46,9 +46,6 @@ in stdenv.mkDerivation rec {
     echo 'sys.exit(main())' >> $out/bin/pip
     chmod +x $out/bin/pip
 
-    # wrap binaries with PYTHONPATH
-    for f in $out/bin/*; do
-      wrapProgram $f --prefix PYTHONPATH ":" $out/${python.sitePackages}/
-    done
+    wrapProgram $out/bin/pip --prefix PYTHONPATH ":" $PYTHONPATH/
   '';
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b01c5d6a8f..887d9b182371 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23,7 +23,7 @@ let
 
   callPackage = pkgs.newScope self;
 
-  bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { };
+  bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { inherit fetchUniversalWheel; };
 
   mkPythonDerivation = makeOverridable( callPackage ../development/interpreters/python/mk-python-derivation.nix {
   });
@@ -41,11 +41,15 @@ let
     let
       _name = if name == null then "${pname}-${version}" else name;
       _pdrv = builtins.parseDrvName _name;
-    in
-      pkgs.fetchurl {
+      data = rec {
         inherit sha256;
+        name = _name;
+        pname = _pdrv.name;
+        version = pdrv.version;
         url = "mirror://pypiio/${kind}/${builtins.substring 0 1 _name}/${_pdrv.name}/${_name}${ext}";
-   });
+      };
+    in
+      pkgs.fetchurl { inherit (data) sha256 url; } // data );
 
   fetchSource = args: fetchPypiMirror (args // { kind = "source"; ext=".tar.gz"; });
   fetchSourceZip = args: fetchPypiMirror (args // { kind = "source"; ext = ".zip";});
