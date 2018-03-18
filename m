From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] forcing unit testing, will implement the tests after i get home
Date: Sun, 18 Mar 2018 01:31:18 +0000
Message-ID: <37291.patch.ac8eadeb1fc5@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/ac8eadeb1fc5ea1c0794c2c44028c1af6ad99d9a
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../em-modules/generic/default.nix            | 15 ++++--
 pkgs/top-level/emscripten-packages.nix        | 46 +++++++++++++++++--
 2 files changed, 53 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
index 16b8f1df595e..332fab8e14aa 100644
--- a/pkgs/development/em-modules/generic/default.nix
+++ b/pkgs/development/em-modules/generic/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, emscripten }:
+{ pkgs, lib, emscripten, python }:
 
 { buildInputs ? [], nativeBuildInputs ? []
 
@@ -11,8 +11,8 @@ pkgs.stdenv.mkDerivation (
   {
 
   name = "emscripten-${args.name}";
-  buildInputs = [ emscripten ] ++ buildInputs;
-  nativeBuildInputs = [ emscripten ] ++ nativeBuildInputs;
+  buildInputs = [ emscripten python ] ++ buildInputs;
+  nativeBuildInputs = [ emscripten python ] ++ nativeBuildInputs;
 
   # fake conftest results with emscripten's python magic
   EMCONFIGURE_JS=2;
@@ -38,9 +38,18 @@ pkgs.stdenv.mkDerivation (
     runHook postBuild
   '';
 
+  doCheck = true;
+
   checkPhase = args.checkPhase or ''
     runHook preCheck
 
+    echo "Please provide a test for your emscripten based library/tool, see libxml2 as an exmple on how to use emcc/node to verify your build"
+    echo ""
+    echo "In normal C 'unresolved symbols' would yield an error and a breake of execution. In contrast, in emscripten they are only a warning which is ok given that emscripten assumptions about shared libraries."
+    echo "  -> https://github.com/kripken/emscripten/wiki/Linking"
+    echo "So just assume the dependencies were built using hydra, then YOU WILL NEVER see the warning and your code depending on a library will always fail!"
+    exit 1
+
     runHook postCheck
   '';
 
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 223d1265e9e5..b1cd2955cdf4 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -11,11 +11,42 @@ rec {
   }).overrideDerivation
     (old: {
       nativeBuildInputs = [ autoreconfHook pkgconfig zlib ];
-      buildInputs = old.buildInputs ++ [ nodejs automake autoconf python ];
+      buildInputs = old.buildInputs ++ [ automake autoconf ];
       configurePhase = ''
         HOME=$TMPDIR
         emconfigure ./configure --prefix=$out 
       '';
+      checkPhase = ''
+        # FIXME write a test
+      '';
+      #checkPhase = ''
+      #  echo "================= testing json_c using node ================="
+
+      #  echo "Compiling a custom test"
+      #  set -x
+      #  ls -lathr 
+      #  emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 tests/test1.c \
+      #    `pkg-config zlib --cflags` \
+      #    `pkg-config zlib --libs` \
+      #    -I .
+      #    -L .libs/
+      #    -ljson_c
+      #    -o ./test1.js
+
+      #  echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
+      #  ${pkgs.nodejs}/bin/node ./test1.js 
+
+      #  exit 1
+
+      #  set +x
+      #  if [ $? -ne 0 ]; then
+      #    echo "xmllint unit test failed, please fix this package"
+      #    exit 1;
+      #  else
+      #    echo "since there is no stupid text containing 'foo xml:id' it seems to work! very good."
+      #  fi
+      #  echo "================= /testing xmllint using node ================="
+      #'';
     });
   
   libxml2 = (pkgs.libxml2.override {
@@ -24,7 +55,7 @@ rec {
   }).overrideDerivation
     (old: { 
       propagatedBuildInputs = [ zlib ];
-      buildInputs = old.buildInputs ++ [ pkgs.python pkgs.pkgconfig ];
+      buildInputs = old.buildInputs ++ [ pkgconfig ];
 
       # just override it with nothing so it does not fail
       autoreconfPhase = "echo autoreconfPhase not used..."; 
@@ -59,7 +90,7 @@ rec {
     name = "xmlmirror";
 
     nativeBuildInputs = [ pkgconfig pkgs.emscriptenPackages.zlib ];
-    buildInputs = [ autoconf automake libtool gnumake libxml2 nodejs python openjdk json_c zlib ];
+    buildInputs = [ autoconf automake libtool gnumake libxml2 nodejs openjdk json_c zlib ];
 
     src = pkgs.fetchgit {
       url = "https://gitlab.com/odfplugfest/xmlmirror.git";
@@ -99,7 +130,9 @@ rec {
       cp *.rng $out/share
       cp README.md $doc/share/${name}
     '';
-    
+    checkPhase = ''
+      # FIXME write a test
+    '';
     postInstall = ''
     '';
   };  
@@ -108,7 +141,7 @@ rec {
     stdenv = pkgs.emscriptenStdenv;
   }).overrideDerivation
     (old: { 
-      buildInputs = old.buildInputs ++ [ python pkgconfig ];
+      buildInputs = old.buildInputs ++ [ pkgconfig ];
       NIX_CFLAGS_COMPILE="";
       configurePhase = ''
         # FIXME: Some tests require writing at $HOME
@@ -128,6 +161,9 @@ rec {
       installPhase = ''
         emmake make install
       '';
+      checkPhase = ''
+        # FIXME write a test
+      '';
       postPatch = pkgs.stdenv.lib.optionalString pkgs.stdenv.isDarwin ''
         substituteInPlace configure \
           --replace '/usr/bin/libtool' 'ar' \
