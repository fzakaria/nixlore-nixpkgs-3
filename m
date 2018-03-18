From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] much more targets are compiling now
Date: Sun, 18 Mar 2018 01:31:14 +0000
Message-ID: <37291.patch.0d329d3ad050@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/0d329d3ad0509130161c9e0a742d078ee24a6329
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emscripten-fastcomp.nix                   |  9 --
 .../compilers/emscripten/default.nix          |  2 -
 pkgs/top-level/emscripten-packages.nix        | 85 ++++++++-----------
 3 files changed, 36 insertions(+), 60 deletions(-)

diff --git a/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix b/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
index 18ab2442ddf9..8f6a5502cc0d 100644
--- a/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
+++ b/pkgs/development/compilers/emscripten-fastcomp/emscripten-fastcomp.nix
@@ -40,15 +40,6 @@ stdenv.mkDerivation rec {
   );
   enableParallelBuilding = true;
 
-#  postBuild = ''
-#    echo "1--------------- in src -----------------"
-#    du -a
-#    echo "2--------------- in dst -----------------"
-#    du -a
-#    echo "3--------------- running test -----------------"
-#    ${python}/bin/python $out/tests/runner.py
-#  '';
-
   passthru = {
     isClang = true;
     inherit gcc;
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 418e32cdc6aa..c9b3106508ba 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -17,8 +17,6 @@ stdenv.mkDerivation {
     inherit rev;
   };
 
-  hardeningDisable = [ "format" ];
-
   buildInputs = [ nodejs cmake python ];
 
   buildCommand = ''
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 80c8c6eb6beb..0761449b8ddd 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -1,67 +1,50 @@
 { pkgs }:
 
+with pkgs;
+
 # emscripten toolchain abstraction for nix
 # https://github.com/NixOS/nixpkgs/pull/16208
 
-with pkgs; rec {
+rec {
   json_c = (pkgs.json_c.override {
-    stdenv = emscriptenStdenv;
+    stdenv = pkgs.emscriptenStdenv;
   }).overrideDerivation
     (old: {
-      nativeBuildInputs = old.nativeBuildInputs ++ [ autoreconfHook pkgconfig ];
-      buildInputs = old.buildInputs ++ [ zlib nodejs automake autoconf python ];
+      nativeBuildInputs = [ autoreconfHook pkgconfig zlib ];
+      buildInputs = old.buildInputs ++ [ nodejs automake autoconf python ];
       configurePhase = ''
         HOME=$TMPDIR
         emconfigure ./configure --prefix=$out 
       '';
     });
   
-  
   libxml2 = (pkgs.libxml2.override {
-    stdenv = emscriptenStdenv;
+    stdenv = pkgs.emscriptenStdenv;
     pythonSupport = false;
   }).overrideDerivation
     (old: { 
-      nativeBuildInputs = old.nativeBuildInputs ++ [ autoreconfHook pkgconfig ];
-      buildInputs = old.buildInputs ++ [ zlib nodejs python ];
+      propagatedBuildInputs = [ zlib ];
+      buildInputs = old.buildInputs ++ [ pkgs.python pkgs.pkgconfig ];
+
       # just override it with nothing so it does not fail
       autoreconfPhase = "echo autoreconfPhase not used..."; 
-
       configurePhase = ''
         HOME=$TMPDIR
         emconfigure ./configure --prefix=$out --without-python
       '';
       checkPhase = ''
         echo "================= testing xmllint using node ================="
-        echo "~~~ ${zlib.static} ~~~"
-        echo "1xx)"
-        echo "pkgs-config zlib --cflags: `pkg-config zlib --cflags`"
-        echo "1xx-)"
-        echo "pkgs-config zlib --libs: `pkg-config zlib --libs`"
-        echo "1xx--)"
+
+        echo "Compiling a custom test"
+        set -x
         emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
         ./.libs/libxml2.a `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
         --embed-file ./test/xmlid/id_err1.xml  
-        
-        # code below works but https://github.com/kripken/emscripten/wiki/Linking#overview-of-dynamic-linking would be so much better to have!
-        #emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
-        #./.libs/libxml2.a `pkg-config zlib --cflags` ${zlibs.static}/lib/libz.a -o ./xmllint.test.js \
-        #--embed-file ./test/xmlid/id_err1.xml  
 
-        # code below fails
-        #emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
-        #./.libs/libxml2.a `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
-        #--embed-file ./test/xmlid/id_err1.xml  
+        echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
+        ${pkgs.nodejs}/bin/node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1 | grep 0bar   
 
-
-        echo "2xx)"
-        # test/xmlid/id_err2.xml:3: validity error : xml:id : attribute type should be ID
-        # <!ATTLIST foo xml:id CDATA #IMPLIED>
-        #                                    ^
-        node ./xmllint.test.js --noout test/xmlid/id_err1.xml
-        echo "3xx)"
-        node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1  | grep 0bar   
-        echo "4xx)"
+        set +x
         if [ $? -ne 0 ]; then
           echo "xmllint unit test failed, please fix this package"
           exit 1;
@@ -72,14 +55,13 @@ with pkgs; rec {
       '';
     });            
   
-  xmlmirror = buildEmscriptenPackage rec {
+  xmlmirror = pkgs.buildEmscriptenPackage rec {
     name = "xmlmirror";
 
-    nativeBuildInputs = [ pkgconfig ];
-    buildInputs = [ autoconf automake libtool gnumake libxml2 nodejs 
-       python openjdk json_c zlib ];
+    nativeBuildInputs = [ pkgconfig pkgs.emscriptenPackages.zlib ];
+    buildInputs = [ autoconf automake libtool gnumake libxml2 nodejs python openjdk json_c zlib ];
 
-    src = fetchgit {
+    src = pkgs.fetchgit {
       url = "https://gitlab.com/odfplugfest/xmlmirror.git";
       rev = "4fd7e86f7c9526b8f4c1733e5c8b45175860a8fd";
       sha256 = "1jasdqnbdnb83wbcnyrp32f36w3xwhwp0wq8lwwmhqagxrij1r4b";
@@ -87,6 +69,8 @@ with pkgs; rec {
      
     configurePhase = ''
       rm -f fastXmlLint.js*
+      # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
+      sed -e "s/TOTAL_MEMORY=234217728/TOTAL_MEMORY=268435456/g" -i Makefile.emEnv
     '';
     
     buildPhase = ''
@@ -117,27 +101,30 @@ with pkgs; rec {
   };  
 
   zlib = (pkgs.zlib.override {
-    stdenv = emscriptenStdenv;
+    stdenv = pkgs.emscriptenStdenv;
   }).overrideDerivation
     (old: { 
-      buildInputs = old.buildInputs ++ [ python ];
+      buildInputs = old.buildInputs ++ [ python pkgconfig ];
+      NIX_CFLAGS_COMPILE="";
       configurePhase = ''
         # FIXME: Some tests require writing at $HOME
         HOME=$TMPDIR
         runHook preConfigure
 
-        export EMCC_DEBUG=2
-
-        emconfigure ./configure --prefix=$out
-        cat configure.log
+        #export EMCC_DEBUG=2
+        emconfigure ./configure --prefix=$out --shared
 
         runHook postConfigure
       '';
-      #buildPhase = ''
-      #  echo "flux2"
-      #  emmake make
-      #'';
-      postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
+      dontStrip = true;
+      outputs = [ "out" ];
+      buildPhase = ''
+        emmake make
+      '';
+      installPhase = ''
+        emmake make install
+      '';
+      postPatch = pkgs.stdenv.lib.optionalString pkgs.stdenv.isDarwin ''
         substituteInPlace configure \
           --replace '/usr/bin/libtool' 'ar' \
           --replace 'AR="libtool"' 'AR="ar"' \
