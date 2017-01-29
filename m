From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bootstrapped pip: further minimize
Date: Sun, 29 Jan 2017 16:52:05 +0000
Message-ID: <22273.patch.5b25d382193e@nixpkgs.nixlore.dev>
In-Reply-To: <22273@nixpkgs.nixlore.dev>
References: <22273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22273/commits/5b25d382193ef7039ab5632a0fa79a2c0ff33d50
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrapped-pip/default.nix              | 31 ++++++-------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 2b7e84b744c9..fcce478a70c5 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, python, fetchurl, makeWrapper, unzip, fetchUniversalWheel, writeText }:
+{ stdenv, python, fetchurl, makeWrapper, unzip, fetchUniversalWheel, writeScriptBin }:
 
 let
   wheel_whl = fetchUniversalWheel {
@@ -25,27 +25,14 @@ let
     pip_whl
   ] ++ stdenv.lib.optional (python.isPy26 or false) argparse_whl;
 
-  
-in stdenv.mkDerivation rec {
-  name = "${python.libPrefix}-bootstrapped-pip-${version}";
-  version = "9.0.1";
+  path_fixup = stdenv.lib.concatMapStrings (p: "sys.path.insert(0, '${p}')\n") inputs;
 
-  PYTHONPATH = stdenv.lib.concatStringsSep ":" inputs;
-  patchPhase = ''
-    mkdir -p $out/bin
-  '';
-  srcs = inputs;
-  unpackPhase = "true";
-  buildInputs = [ python makeWrapper];
 
-  installPhase = ''
+in (writeScriptBin "pip" ''
+    #!${python.interpreter}
+    import sys
+    ${path_fixup}
+    from pip import main
+    sys.exit(main())
+  '')
 
-    # install pip binary
-    echo '#!${python.interpreter}' > $out/bin/pip
-    echo 'import sys;from pip import main' >> $out/bin/pip
-    echo 'sys.exit(main())' >> $out/bin/pip
-    chmod +x $out/bin/pip
-
-    wrapProgram $out/bin/pip --prefix PYTHONPATH ":" $PYTHONPATH/
-  '';
-}
