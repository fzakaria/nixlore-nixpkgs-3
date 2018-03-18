From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] tiny fixes
Date: Sun, 18 Mar 2018 01:31:21 +0000
Message-ID: <37291.patch.a56eb4f2a6b6@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/a56eb4f2a6b69f16fb6f436839f2f2621f051ecb
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 1574b22a7df9..5b5b32b89da5 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -44,7 +44,7 @@ rec {
     });
   
   libxml2 = (pkgs.libxml2.override {
-    stdenv = pkgs.emscriptenStdenv;
+    stdenv = emscriptenStdenv;
     pythonSupport = false;
   }).overrideDerivation
     (old: { 
@@ -58,7 +58,7 @@ rec {
         emconfigure ./configure --prefix=$out --without-python
       '';
       checkPhase = ''
-        echo "================= testing xmllint using node ================="
+        echo "================= testing libxml2 using node ================="
 
         echo "Compiling a custom test"
         set -x
@@ -76,7 +76,7 @@ rec {
         else
           echo "since there is no stupid text containing 'foo xml:id' it seems to work! very good."
         fi
-        echo "================= /testing xmllint using node ================="
+        echo "================= /testing libxml2 using node ================="
       '';
     });            
   
@@ -84,6 +84,7 @@ rec {
     name = "xmlmirror";
 
     buildInputs = [ pkgconfig autoconf automake libtool gnumake libxml2 nodejs openjdk json_c ];
+    nativeBuildInputs = [ pkgconfig zlib ];
 
     src = pkgs.fetchgit {
       url = "https://gitlab.com/odfplugfest/xmlmirror.git";
@@ -99,6 +100,8 @@ rec {
       # https://github.com/kripken/emscripten/issues/6344
       # https://gitlab.com/odfplugfest/xmlmirror/issues/9
       sed -e "s/\$(JSONC_LDFLAGS) \$(ZLIB_LDFLAGS) \$(LIBXML20_LDFLAGS)/\$(JSONC_LDFLAGS) \$(LIBXML20_LDFLAGS) \$(ZLIB_LDFLAGS) /g" -i Makefile.emEnv
+      # https://gitlab.com/odfplugfest/xmlmirror/issues/11
+      sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
     '';
     
     buildPhase = ''
@@ -124,9 +127,7 @@ rec {
       cp README.md $doc/share/${name}
     '';
     checkPhase = ''
-      # FIXME write a test
-    '';
-    postInstall = ''
+      
     '';
   };  
 
