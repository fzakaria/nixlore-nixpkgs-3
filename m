From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] backup commit
Date: Sun, 18 Mar 2018 01:31:13 +0000
Message-ID: <37291.patch.a8f40e4a4a5d@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/a8f40e4a4a5dca0aa36447ceadab1c3ca72e8905
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emscripten-fastcomp.nix                   |  6 ++--
 .../compilers/emscripten/default.nix          | 16 +++++----
 pkgs/top-level/emscripten-packages.nix        | 34 +++++++++++++++++--
 3 files changed, 45 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix b/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
index 456500b0ce32..18ab2442ddf9 100644
--- a/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
+++ b/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
@@ -1,7 +1,7 @@
 { stdenv, llvm, fetchFromGitHub, cmake, python, gtest, ... }:
 
 let
-  rev = "1.37.36";
+  rev = "1.37.28";
   gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;
 in
 stdenv.mkDerivation rec {
@@ -10,14 +10,14 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "kripken";
     repo = "emscripten-fastcomp";
-    sha256 = "04j698gmp686b5lricjakm5hyh2z2kh28m1ffkghmkyz4zkzmx98";
+    sha256 = "0cdn1c9ybjf8qnq05as01n2d8hv6m9qz2gw3414czxk3faqkkj1y";
     inherit rev;
   };
 
   srcFL = fetchFromGitHub {
     owner = "kripken";
     repo = "emscripten-fastcomp-clang";
-    sha256 = "1ici51mmpgg80xk3y8f376nbbfak6rz27qdy98l8lxkrymklp5g5";
+    sha256 = "1l4pym8ak7ighkdi555zggs1c4km39myw2wpq1cj7r990hk9gcdg";
     inherit rev;
   };
 
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 048ae41220d0..418e32cdc6aa 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -3,7 +3,7 @@
 }:
 
 let
-  rev = "1.37.36";
+  rev = "1.37.28";
   appdir = "share/emscripten";
 in
 
@@ -13,10 +13,12 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "kripken";
     repo = "emscripten";
-    sha256 = "02p0cp86vd1mydlpq544xbydggpnrq9dhbxx7h08j235frjm5cdc";
+    sha256 = "0hix1m7lgw63dgsxcgdp2fj0r2va0afdz9srm9m4lv28g459a5mw";
     inherit rev;
   };
 
+  hardeningDisable = [ "format" ];
+
   buildInputs = [ nodejs cmake python ];
 
   buildCommand = ''
@@ -40,20 +42,22 @@ stdenv.mkDerivation {
     echo "COMPILER_ENGINE = NODE_JS" >> $out/${appdir}/config
     echo "CLOSURE_COMPILER = '${closurecompiler}/share/java/closure-compiler-v${closurecompiler.version}.jar'" >> $out/${appdir}/config
     echo "JAVA = '${jre}/bin/java'" >> $out/${appdir}/config
+    # to make the tests work
+    echo "SPIDERMONKEY_ENGINE = []" >> $out/${appdir}/config
   ''
   + stdenv.lib.optionalString enableWasm ''
     echo "BINARYEN_ROOT = '${binaryen}'" >> $out/share/emscripten/config
-
+  ''
+  +
+  ''
     echo "--------------- running test -----------------"
     HOME=$TMPDIR
     cp $out/${appdir}/config $HOME/.emscripten
-    echo "SPIDERMONKEY_ENGINE = []" >> $HOME/.emscripten
-    cat $HOME/.emscripten
     export PATH=$PATH:$out/bin
 
     #export EMCC_DEBUG=2  
     ${python}/bin/python $src/tests/runner.py test_hello_world
-    echo "--------------- running test -----------------"
+    echo "--------------- /running test -----------------"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 664dce43508d..80c8c6eb6beb 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -29,17 +29,39 @@ with pkgs; rec {
 
       configurePhase = ''
         HOME=$TMPDIR
-        emconfigure ./configure --prefix=$out 
+        emconfigure ./configure --prefix=$out --without-python
       '';
       checkPhase = ''
         echo "================= testing xmllint using node ================="
+        echo "~~~ ${zlib.static} ~~~"
+        echo "1xx)"
+        echo "pkgs-config zlib --cflags: `pkg-config zlib --cflags`"
+        echo "1xx-)"
+        echo "pkgs-config zlib --libs: `pkg-config zlib --libs`"
+        echo "1xx--)"
         emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
         ./.libs/libxml2.a `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
         --embed-file ./test/xmlid/id_err1.xml  
+        
+        # code below works but https://github.com/kripken/emscripten/wiki/Linking#overview-of-dynamic-linking would be so much better to have!
+        #emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
+        #./.libs/libxml2.a `pkg-config zlib --cflags` ${zlibs.static}/lib/libz.a -o ./xmllint.test.js \
+        #--embed-file ./test/xmlid/id_err1.xml  
+
+        # code below fails
+        #emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
+        #./.libs/libxml2.a `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
+        #--embed-file ./test/xmlid/id_err1.xml  
+
+
+        echo "2xx)"
         # test/xmlid/id_err2.xml:3: validity error : xml:id : attribute type should be ID
         # <!ATTLIST foo xml:id CDATA #IMPLIED>
         #                                    ^
+        node ./xmllint.test.js --noout test/xmlid/id_err1.xml
+        echo "3xx)"
         node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1  | grep 0bar   
+        echo "4xx)"
         if [ $? -ne 0 ]; then
           echo "xmllint unit test failed, please fix this package"
           exit 1;
@@ -98,15 +120,23 @@ with pkgs; rec {
     stdenv = emscriptenStdenv;
   }).overrideDerivation
     (old: { 
+      buildInputs = old.buildInputs ++ [ python ];
       configurePhase = ''
         # FIXME: Some tests require writing at $HOME
         HOME=$TMPDIR
         runHook preConfigure
 
-        ./configure --prefix=$out 
+        export EMCC_DEBUG=2
+
+        emconfigure ./configure --prefix=$out
+        cat configure.log
 
         runHook postConfigure
       '';
+      #buildPhase = ''
+      #  echo "flux2"
+      #  emmake make
+      #'';
       postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
         substituteInPlace configure \
           --replace '/usr/bin/libtool' 'ar' \
