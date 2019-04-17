From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsEmscripten: emscripten package set using cross toolchain
Date: Wed, 17 Apr 2019 17:39:36 +0000
Message-ID: <59784.patch.3844bb75b1d8@nixpkgs.nixlore.dev>
In-Reply-To: <59784@nixpkgs.nixlore.dev>
References: <59784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59784/commits/3844bb75b1d8e857ce92c68d80a35c48670d6bfb
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement the emscripten package set using the cross toolchain in a similar
way as `pkgsCross`.
---
 .../em-modules/generic/default.nix            | 66 ----------------
 pkgs/stdenv/adapters.nix                      |  2 +
 pkgs/stdenv/emscripten-adapter.nix            | 66 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 pkgs/top-level/emscripten-packages.nix        | 78 +++++++++----------
 pkgs/top-level/stage.nix                      | 12 +++
 6 files changed, 121 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/development/em-modules/generic/default.nix
 create mode 100644 pkgs/stdenv/emscripten-adapter.nix

diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
deleted file mode 100644
index f03e6e42739a..000000000000
--- a/pkgs/development/em-modules/generic/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ pkgs, lib, emscripten, python }:
-
-{ buildInputs ? [], nativeBuildInputs ? []
-
-, enableParallelBuilding ? true
-
-, meta ? {}, ... } @ args:
-
-pkgs.stdenv.mkDerivation (
-  args // 
-  {
-
-  name = "emscripten-${args.name}";
-  buildInputs = [ emscripten python ] ++ buildInputs;
-  nativeBuildInputs = [ emscripten python ] ++ nativeBuildInputs;
-
-  # fake conftest results with emscripten's python magic
-  EMCONFIGURE_JS=2;
-
-  configurePhase = args.configurePhase or ''
-    # FIXME: Some tests require writing at $HOME
-    HOME=$TMPDIR
-    runHook preConfigure
-
-    emconfigure ./configure --prefix=$out
-
-    runHook postConfigure
-  '';
-
-  buildPhase = args.buildPhase or ''
-    runHook preBuild
-
-    HOME=$TMPDIR
-    emmake make
-
-    runHook postBuild
-  '';
-
-  doCheck = true;
-
-  checkPhase = args.checkPhase or ''
-    runHook preCheck
-
-    echo "Please provide a test for your emscripten based library/tool, see libxml2 as an exmple on how to use emcc/node to verify your build"
-    echo ""
-    echo "In normal C 'unresolved symbols' would yield an error and a breake of execution. In contrast, in emscripten they are only a warning which is ok given that emscripten assumptions about shared libraries."
-    echo "  -> https://github.com/kripken/emscripten/wiki/Linking"
-    echo "So just assume the dependencies were built using hydra, then YOU WILL NEVER see the warning and your code depending on a library will always fail!"
-    exit 1
-
-    runHook postCheck
-  '';
-
-  enableParallelBuilding = args.enableParallelBuilding or true;
-
-  meta = {
-    # Add default meta information
-    platforms = lib.platforms.all;
-    # Do not build this automatically
-    hydraPlatforms = [];
-  } // meta // {
-    # add an extra maintainer to every package
-    maintainers = (meta.maintainers or []) ++
-                  [ lib.maintainers.qknight ];
-  };
-})
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 7823d6413442..c35585238585 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -195,4 +195,6 @@ rec {
         allowSubstitutes = false;
       });
     };
+
+  emscriptenAdapter = import ./emscripten-adapter.nix { inherit (pkgs) lib emscripten python; };
 }
diff --git a/pkgs/stdenv/emscripten-adapter.nix b/pkgs/stdenv/emscripten-adapter.nix
new file mode 100644
index 000000000000..c431fb9256c1
--- /dev/null
+++ b/pkgs/stdenv/emscripten-adapter.nix
@@ -0,0 +1,66 @@
+{ lib, emscripten, python }:
+
+stdenv: (stdenv // {
+
+mkDerivation = args: stdenv.mkDerivation ( args // {
+
+  name = "emscripten-${args.name or args.pname}";
+
+#   name = "emscripten-${args.name}";
+  buildInputs = (args.buildInputs or []) ++ [ emscripten python ];
+  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ emscripten python ];
+
+  # fake conftest results with emscripten's python magic
+  EMCONFIGURE_JS=2;
+
+  configurePhase = args.configurePhase or ''
+    # FIXME: Some tests require writing at $HOME
+    HOME=$TMPDIR
+    runHook preConfigure
+
+    emconfigure ./configure --prefix=$out
+
+    runHook postConfigure
+  '';
+
+  buildPhase = args.buildPhase or ''
+    runHook preBuild
+
+    HOME=$TMPDIR
+    emmake make
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = args.checkPhase or ''
+    runHook preCheck
+
+    echo "Please provide a test for your emscripten based library/tool, see libxml2 as an exmple on how to use emcc/node to verify your build"
+    echo ""
+    echo "In normal C 'unresolved symbols' would yield an error and a breake of execution. In contrast, in emscripten they are only a warning which is ok given that emscripten assumptions about shared libraries."
+    echo "  -> https://github.com/kripken/emscripten/wiki/Linking"
+    echo "So just assume the dependencies were built using hydra, then YOU WILL NEVER see the warning and your code depending on a library will always fail!"
+    exit 1
+
+    runHook postCheck
+  '';
+
+  enableParallelBuilding = args.enableParallelBuilding or true;
+
+  meta = let
+    meta' = args.meta or {};
+  in {
+    # Add default meta information
+    platforms = lib.platforms.all;
+    # Do not build this automatically
+    hydraPlatforms = [];
+  } // meta' // {
+    # add an extra maintainer to every package
+    maintainers = (meta'.maintainers or []) ++
+                  [ lib.maintainers.qknight ];
+  };
+});
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d70614bf35a4..e2894e12e659 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2561,7 +2561,7 @@ in
 
   ### DEVELOPMENT / EMSCRIPTEN
 
-  buildEmscriptenPackage = callPackage ../development/em-modules/generic { };
+#   buildEmscriptenPackage = callPackage ../development/em-modules/generic { };
 
   carp = callPackage ../development/compilers/carp { };
 
@@ -2575,9 +2575,9 @@ in
 
   emscriptenfastcomp = emscriptenfastcompPackages.emscriptenfastcomp;
 
-  emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
+#   emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
 
-  emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
+#   emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
 
   efibootmgr = callPackage ../tools/system/efibootmgr { };
 
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 5b5b32b89da5..705d49f3f642 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -1,21 +1,22 @@
-{ pkgs }:
-
-with pkgs;
+# Overlay that builds emscripten packages.
 
 # emscripten toolchain abstraction for nix
 # https://github.com/NixOS/nixpkgs/pull/16208
 
-rec {
-  json_c = (pkgs.json_c.override {
-    stdenv = pkgs.emscriptenStdenv;
-  }).overrideDerivation
-    (old: {
+self: super:
+
+with super;
+
+{
+  stdenv = super.stdenvAdapters.emscriptenAdapter super.stdenv;
+
+  json_c = super.json_c.overrideDerivation (old: {
       nativeBuildInputs = [ autoreconfHook pkgconfig ];
       propagatedBuildInputs = [ zlib ];
       buildInputs = old.buildInputs ++ [ automake autoconf ];
       configurePhase = ''
         HOME=$TMPDIR
-        emconfigure ./configure --prefix=$out 
+        emconfigure ./configure --prefix=$out
       '';
       checkPhase = ''
         echo "================= testing json_c using node ================="
@@ -29,8 +30,8 @@ rec {
           .libs/libjson-c.so \
           -o ./test1.js
 
-        echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
-        ${pkgs.nodejs}/bin/node ./test1.js 
+        echo "Using node to execute the test which basically outputs an error on stderr which we grep for"
+        ${super.nodejs}/bin/node ./test1.js
 
         set +x
         if [ $? -ne 0 ]; then
@@ -42,17 +43,16 @@ rec {
         echo "================= /testing json_c using node ================="
       '';
     });
-  
-  libxml2 = (pkgs.libxml2.override {
-    stdenv = emscriptenStdenv;
+
+  libxml2 = (super.libxml2.override {
     pythonSupport = false;
   }).overrideDerivation
-    (old: { 
+    (old: {
       propagatedBuildInputs = [ zlib ];
-      buildInputs = old.buildInputs ++ [ pkgconfig ];
+      buildInputs = old.buildInputs ++ [ super.pkgconfig ];
 
       # just override it with nothing so it does not fail
-      autoreconfPhase = "echo autoreconfPhase not used..."; 
+      autoreconfPhase = "echo autoreconfPhase not used...";
       configurePhase = ''
         HOME=$TMPDIR
         emconfigure ./configure --prefix=$out --without-python
@@ -64,10 +64,10 @@ rec {
         set -x
         emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
         ./.libs/libxml2.a `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
-        --embed-file ./test/xmlid/id_err1.xml  
+        --embed-file ./test/xmlid/id_err1.xml
 
-        echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
-        ${pkgs.nodejs}/bin/node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1 | grep 0bar   
+        echo "Using node to execute the test which basically outputs an error on stderr which we grep for"
+        ${super.nodejs}/bin/node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1 | grep 0bar
 
         set +x
         if [ $? -ne 0 ]; then
@@ -78,20 +78,20 @@ rec {
         fi
         echo "================= /testing libxml2 using node ================="
       '';
-    });            
-  
-  xmlmirror = pkgs.buildEmscriptenPackage rec {
+    });
+
+  xmlmirror = stdenv.mkDerivation rec {
     name = "xmlmirror";
 
     buildInputs = [ pkgconfig autoconf automake libtool gnumake libxml2 nodejs openjdk json_c ];
     nativeBuildInputs = [ pkgconfig zlib ];
 
-    src = pkgs.fetchgit {
+    src = super.fetchgit {
       url = "https://gitlab.com/odfplugfest/xmlmirror.git";
       rev = "4fd7e86f7c9526b8f4c1733e5c8b45175860a8fd";
       sha256 = "1jasdqnbdnb83wbcnyrp32f36w3xwhwp0wq8lwwmhqagxrij1r4b";
     };
-     
+
     configurePhase = ''
       rm -f fastXmlLint.js*
       # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
@@ -103,18 +103,18 @@ rec {
       # https://gitlab.com/odfplugfest/xmlmirror/issues/11
       sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
     '';
-    
+
     buildPhase = ''
       HOME=$TMPDIR
       make -f Makefile.emEnv
     '';
-    
+
     outputs = [ "out" "doc" ];
-    
+
     installPhase = ''
       mkdir -p $out/share
       mkdir -p $doc/share/${name}
-      
+
       cp Demo* $out/share
       cp -R codemirror-5.12 $out/share
       cp fastXmlLint.js* $out/share
@@ -127,15 +127,13 @@ rec {
       cp README.md $doc/share/${name}
     '';
     checkPhase = ''
-      
+
     '';
-  };  
+  };
 
-  zlib = (pkgs.zlib.override {
-    stdenv = pkgs.emscriptenStdenv;
-  }).overrideDerivation
-    (old: rec { 
-      buildInputs = old.buildInputs ++ [ pkgconfig ];
+  zlib = super.zlib.overrideDerivation
+    (old: rec {
+      buildInputs = old.buildInputs ++ [ super.pkgconfig ];
       # we need to reset this setting!
       NIX_CFLAGS_COMPILE="";
       configurePhase = ''
@@ -165,7 +163,7 @@ rec {
         libz.so.${old.version} -I . -o example.js
 
         echo "Using node to execute the test"
-        ${pkgs.nodejs}/bin/node ./example.js 
+        ${super.nodejs}/bin/node ./example.js
 
         set +x
         if [ $? -ne 0 ]; then
@@ -177,12 +175,12 @@ rec {
         echo "================= /testing zlib using node ================="
       '';
 
-      postPatch = pkgs.stdenv.lib.optionalString pkgs.stdenv.isDarwin ''
+      postPatch = super.stdenv.lib.optionalString super.stdenv.isDarwin ''
         substituteInPlace configure \
           --replace '/usr/bin/libtool' 'ar' \
           --replace 'AR="libtool"' 'AR="ar"' \
           --replace 'ARFLAGS="-o"' 'ARFLAGS="-r"'
       '';
-    }); 
-  
+    });
+
 }
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 9f4b63293ef6..236e747b74eb 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -225,6 +225,18 @@ let
         };
       };
     });
+
+    # Emscripten packages.
+    pkgsEmscripten = nixpkgsFun ({
+      overlays = [ (self': super': {
+        pkgsEmscripten = super';
+      })] ++ overlays;
+      crossOverlays = [ (import ./emscripten-packages.nix) ];
+      crossSystem = {
+        parsed = stdenv.hostPlatform.parsed;
+      };
+    });
+
   };
 
   # The complete chain of package set builders, applied from top to bottom.
