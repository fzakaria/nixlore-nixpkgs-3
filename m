From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] Added mkDerivationWithCrossArg in order to fix the libxml2 derivation and make it not depend on the crossSystem argument.
Date: Wed, 07 Sep 2016 06:24:27 +0000
Message-ID: <18386.patch.48875231a7ef@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/48875231a7efc1c76a85c0e6858c6c161d97735a
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libxml2/default.nix | 29 +++++++++++--------
 pkgs/stdenv/adapters.nix                      | 23 ++++++++++++++-
 pkgs/stdenv/generic/default.nix               |  5 ++++
 test/cross_system.nix                         |  3 +-
 4 files changed, 46 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index ab3654cb626b..7ab5e3e9afa0 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -1,7 +1,12 @@
 { stdenv, lib, fetchurl, zlib, xz, python, findXMLCatalogs, libiconv, fetchpatch
-, supportPython ? (! stdenv ? cross) }:
+, supportPython ? null }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivationWithCrossArg(cross:
+  let
+    supportPythonReally = if supportPython == null
+                          then cross == null
+                          else supportPython;
+  in rec {
   name = "libxml2-${version}";
   version = "2.9.4";
 
@@ -18,10 +23,10 @@ stdenv.mkDerivation rec {
   };
 
   outputs = [ "bin" "dev" "out" "doc" ]
-    ++ lib.optional supportPython "py";
-  propagatedBuildOutputs = "out bin" + lib.optionalString supportPython " py";
+    ++ lib.optional supportPythonReally "py";
+  propagatedBuildOutputs = "out bin" + lib.optionalString supportPythonReally " py";
 
-  buildInputs = lib.optional supportPython python
+  buildInputs = lib.optional supportPythonReally python
     # Libxml2 has an optional dependency on liblzma.  However, on impure
     # platforms, it may end up using that from /usr/lib, and thus lack a
     # RUNPATH for that, leading to undefined references for its users.
@@ -29,25 +34,25 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ zlib findXMLCatalogs ];
 
-  configureFlags = lib.optional supportPython "--with-python=${python}"
+  configureFlags = lib.optional supportPythonReally "--with-python=${python}"
     ++ [ "--exec_prefix=$dev" ];
 
   enableParallelBuilding = true;
 
   doCheck = !stdenv.isDarwin;
 
-  crossAttrs = lib.optionalAttrs (stdenv.cross.libc == "msvcrt") {
+  crossAttrs = lib.optionalAttrs (cross.libc == "msvcrt") {
     # creating the DLL is broken ATM
     dontDisableStatic = true;
     configureFlags = configureFlags ++ [ "--disable-shared" ];
 
     # libiconv is a header dependency - propagating is enough
     propagatedBuildInputs =  [ findXMLCatalogs libiconv ];
-  };
+  } // { supportPythonReally = false; };
 
-  preInstall = lib.optionalString supportPython
+  preInstall = lib.optionalString supportPythonReally
     ''substituteInPlace python/libxml2mod.la --replace "${python}" "$py"'';
-  installFlags = lib.optionalString supportPython
+  installFlags = lib.optionalString supportPythonReally
     ''pythondir="$(py)/lib/${python.libPrefix}/site-packages"'';
 
   postFixup = ''
@@ -56,7 +61,7 @@ stdenv.mkDerivation rec {
     moveToOutput share/man/man1 "$bin"
   '';
 
-  passthru = { inherit version; pythonSupport = supportPython; };
+  passthru = { inherit version; pythonSupport = supportPythonReally; };
 
   meta = {
     homepage = http://xmlsoft.org/;
@@ -65,4 +70,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.eelco ];
   };
-}
+})
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 11f9a43c035e..ed38339da21a 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -57,7 +57,7 @@ rec {
   # Return a modified stdenv that adds a cross compiler to the
   # builds.
   makeStdenvCross = stdenv: cross: binutilsCross: gccCross: stdenv //
-    { mkDerivation = {name ? "", buildInputs ? [], nativeBuildInputs ? [],
+    rec { mkDerivation = {name ? "", buildInputs ? [], nativeBuildInputs ? [],
             propagatedBuildInputs ? [], propagatedNativeBuildInputs ? [],
             selfNativeBuildInput ? false, ...}@args: let
 
@@ -115,6 +115,27 @@ rec {
         in nativeDrv // {
           inherit crossDrv nativeDrv;
         };
+
+      # mkDerivationWithCrossArg allows us to make arbitary changes to
+      # derivation depending on what system we are cross-compiling for, without
+      # affecting the native derivation.  The argument to
+      # mkDerivationWithCrossArg, attrFunc, should be a function that takes a
+      # single argument named cross.  When cross is null, attrFunc should return
+      # the attributes for making a native version of the derivation (one that
+      # runs on the system on which it was built).  When cross is not null, it
+      # will be equal to the top-level crossSystem argument (and equal to
+      # stdenv.cross), and attrFunc should return the attributes for
+      # cross-compiling a derivation to be run on the specified system.
+      #
+      # It is often an error to use "stdenv ? cross" or "stdenv.cross" in an
+      # expression for a derivation (outside of crossAttrs), because then the
+      # presence of the crossSystem argument might end up affecting the native
+      # derivation.  Instead, use mkDerivationWithCrossArg and write
+      # conditionals based on the cross argument that gets passed to attrFunc.
+      mkDerivationWithCrossArg = attrFunc:
+        let nativeDrv = (mkDerivation (attrFunc null)).nativeDrv;
+            crossDrv = (mkDerivation (attrFunc cross)).crossDrv;
+        in nativeDrv // { inherit crossDrv nativeDrv; };
     } // {
       inherit cross gccCross binutilsCross;
       ccCross = gccCross;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index e71c2f770b9b..c32473fd943c 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -256,6 +256,9 @@ let
       # derivation (e.g., in assertions).
       passthru);
 
+  # This gets overridden in makeStdvenvCross to do something more useful.
+  mkDerivationWithCrossArg = attrFunc: mkDerivation (attrFunc null);
+
   # The stdenv that we are producing.
   result =
     derivation (
@@ -335,6 +338,8 @@ let
 
       inherit mkDerivation;
 
+      inherit mkDerivationWithCrossArg;
+
       # For convenience, bring in the library functions in lib/ so
       # packages don't have to do that themselves.
       inherit lib;
diff --git a/test/cross_system.nix b/test/cross_system.nix
index dbe94afe0ead..c63e49321f36 100644
--- a/test/cross_system.nix
+++ b/test/cross_system.nix
@@ -23,6 +23,7 @@ rec {
 
   sameLibiconv = pkgs.libiconv == pkgsWithCross.libiconv;
   sameLibtool = pkgs.libtool == pkgsWithCross.libtool;
+  sameLibxml2 = pkgs.libxml2 == pkgsWithCross.libxml2;
   sameGcc6 = pkgs.gcc6 == pkgsWithCross.gcc6;
   sameGcc5 = pkgs.gcc5 == pkgsWithCross.gcc5;
   sameGcc49 = pkgs.gcc49 == pkgsWithCross.gcc49;
@@ -32,5 +33,5 @@ rec {
   # TODO: Test that *all* GCCs are the same:
   # sameGcc = sameGcc6 && sameGcc5 && sameGcc49 && sameGcc48 && sameGcc45;
 
-  testsPass = sameLibiconv && sameGcc5 && sameLibtool;
+  testsPass = sameLibiconv && sameLibtool && sameLibxml2 && sameGcc5;
 }
