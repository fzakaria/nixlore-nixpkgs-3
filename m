From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update picolisp to 3.1.6
Date: Wed, 18 Jun 2014 21:55:42 +0000
Message-ID: <3006.patch.0c43fe9e9d74@nixpkgs.nixlore.dev>
In-Reply-To: <3006@nixpkgs.nixlore.dev>
References: <3006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3006/commits/0c43fe9e9d74827d863684d4ef0c8be55c2f0251
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/picolisp/32.nix | 53 +++++++++++++++
 pkgs/development/interpreters/picolisp/64.nix | 54 +++++++++++++++
 .../interpreters/picolisp/default.nix         | 66 -------------------
 .../development/interpreters/picolisp/wrap.sh |  2 +
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 112 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/development/interpreters/picolisp/32.nix
 create mode 100644 pkgs/development/interpreters/picolisp/64.nix
 delete mode 100644 pkgs/development/interpreters/picolisp/default.nix
 create mode 100755 pkgs/development/interpreters/picolisp/wrap.sh

diff --git a/pkgs/development/interpreters/picolisp/32.nix b/pkgs/development/interpreters/picolisp/32.nix
new file mode 100644
index 000000000000..c82266a0b41d
--- /dev/null
+++ b/pkgs/development/interpreters/picolisp/32.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, gcc, openssl }:
+
+stdenv.mkDerivation rec {
+  version = "3.1.6";
+  name = "picolisp-${version}";
+
+  src = fetchurl {
+    url = "http://software-lab.de/picoLisp-${version}.tgz";
+    sha256 = "0b6cfpwabd275l5gkkn051jfjy8mir833p28aaippzq262qvas45";
+  };
+
+  buildInputs = [ stdenv gcc openssl ];
+
+  wrapper = ./wrap.sh;
+
+  buildCommand = ''
+    mkdir -p "$out"
+    mkdir -p "$out"/bin
+    mkdir -p "$out"/share/picolisp/img
+    mkdir -p "$out"/share/picolisp/loc
+    mkdir -p "$out"/share/picolisp/lib
+    mkdir -p "$out"/lib/picolisp/bin
+    mkdir -p "$out"/share/emacs/site-lisp/picolisp
+    mkdir -p "$out"/share/picolisp
+    tar -xvf "$src"
+    cd picoLisp/src
+    make all
+    cd ..
+    # picolisp doesn't have an 'install' target. The steps below follow the
+    # debian install layout with workarounds for shbang paths being too long.
+    cp bin/* "$out"/bin
+    cp img/* "$out"/share/picolisp/img
+    cp loc/* "$out"/share/picolisp/loc
+    cp lib/el/*.el "$out"/share/emacs/site-lisp/picolisp
+    cp -r *.l lib.css app games misc test "$out"/share/picolisp/
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/pil >"$out"/bin/pil.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/psh >"$out"/bin/psh.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/watchdog >"$out"/bin/watchdog.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/replica >"$out"/bin/replica.wrapped
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/pil.wrapped@g" "$wrapper" >"$out"/bin/pil
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/psh.wrapped@g" "$wrapper" >"$out"/bin/psh
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/watchdog.wrapped@g" "$wrapper" >"$out"/bin/watchdog
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/replica.wrapped@g" "$wrapper" >"$out"/bin/replica
+  '';
+  meta = {
+    description = "An interpreter for a small Lisp dialect with builtin DB";
+    homepage = "http://www.software-lab.de/down.html";
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.mit;
+  };
+}
+
diff --git a/pkgs/development/interpreters/picolisp/64.nix b/pkgs/development/interpreters/picolisp/64.nix
new file mode 100644
index 000000000000..cb42b86b17f3
--- /dev/null
+++ b/pkgs/development/interpreters/picolisp/64.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchurl, gcc, openssl, picolisp32 }:
+
+stdenv.mkDerivation rec {
+  version = "3.1.6";
+  name = "picolisp-${version}";
+
+  src = fetchurl {
+    url = "http://software-lab.de/picoLisp-${version}.tgz";
+    sha256 = "0b6cfpwabd275l5gkkn051jfjy8mir833p28aaippzq262qvas45";
+  };
+
+  buildInputs = [ stdenv gcc openssl picolisp32 ];
+
+  bootstrap = picolisp32;
+  wrapper = ./wrap.sh;
+
+  buildCommand = ''
+    mkdir -p "$out"
+    mkdir -p "$out"/bin
+    mkdir -p "$out"/share/picolisp/img
+    mkdir -p "$out"/share/picolisp/loc
+    mkdir -p "$out"/share/picolisp/lib
+    mkdir -p "$out"/lib/picolisp/bin
+    mkdir -p "$out"/share/emacs/site-lisp/picolisp
+    mkdir -p "$out"/share/picolisp
+    tar -xvf "$src"
+    cd picoLisp/src64
+    sed -e "s@/usr/@$bootstrap/@g" -i mkAsm
+    make
+    cd ..
+    cp bin/* "$out"/bin
+    cp img/* "$out"/share/picolisp/img
+    cp loc/* "$out"/share/picolisp/loc
+    cp -r lib "$out"/share/picolisp/
+    cp lib/el/*.el "$out"/share/emacs/site-lisp/picolisp
+    cp -r *.l lib.css app games misc test "$out"/share/picolisp/
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/pil >"$out"/bin/pil.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/psh >"$out"/bin/psh.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/watchdog >"$out"/bin/watchdog.wrapped
+    sed -e "1s@.*@#!$out/bin/picolisp $out/share/picolisp/lib.l@g" "$out"/bin/replica >"$out"/bin/replica.wrapped
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/pil.wrapped@g" "$wrapper" >"$out"/bin/pil
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/psh.wrapped@g" "$wrapper" >"$out"/bin/psh
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/watchdog.wrapped@g" "$wrapper" >"$out"/bin/watchdog
+    sed -e "s@PICOLISP@$out/bin/picolisp@g" -e "s@LIB@$out/share/picolisp/lib.l@g" -e "s@WRAPPED@$out/bin/replica.wrapped@g" "$wrapper" >"$out"/bin/replica
+  '';
+  meta = {
+    description = "An interpreter for a small Lisp dialect with builtin DB";
+    homepage = "http://www.software-lab.de/down.html";
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.mit;
+  };
+}
+
diff --git a/pkgs/development/interpreters/picolisp/default.nix b/pkgs/development/interpreters/picolisp/default.nix
deleted file mode 100644
index 196e7068e146..000000000000
--- a/pkgs/development/interpreters/picolisp/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-x@{builderDefsPackage
-  , jdk /* only used in bootstrap */
-  , ...}:
-builderDefsPackage
-(a :  
-let 
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
-    [];
-
-  buildInputs = map (n: builtins.getAttr n x)
-    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
-  sourceInfo = rec {
-    baseName="picolisp";
-    tarballBaseName="picoLisp";
-    version="3.0.5";
-    name="${baseName}-${version}";
-    tarballName="${tarballBaseName}-${version}";
-    extension="tgz";
-    url="http://www.software-lab.de/${tarballName}.${extension}";
-    hash="07w2aygllkmnfcnby3dy88n9giqsas35s77rp2lr2ll5yy2hkc0x";
-  };
-in
-rec {
-  src = a.fetchurl {
-    url = sourceInfo.url;
-    sha256 = sourceInfo.hash;
-  };
-
-  inherit (sourceInfo) name version;
-  inherit buildInputs;
-
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["doMake" "doDeploy"];
-
-  goSrcDir = if a.stdenv.system == "x86_64-linux" then 
-    "cd src64" else "cd src";
-  makeFlags = [''PREFIX=$out''];
-
-  doDeploy = a.fullDepEntry (''
-    cd ..
-
-    sed -e "s@/usr/@$out/@g" -i bin/pil
-
-    mkdir -p "$out/share/picolisp" "$out/lib" "$out/bin"
-    cp -r . "$out/share/picolisp/build-dir"
-    ln -s "$out/share/picolisp/build-dir" "$out/lib/picolisp"
-    ln -s "$out/lib/picolisp/bin/picolisp" "$out/bin/picolisp"
-  '') ["minInit" "defEnsureDir" "doMake"];
-      
-  meta = {
-    description = "An interpreter for a small Lisp dialect with builtin DB";
-    maintainers = with a.lib.maintainers;
-    [
-      raskin
-    ];
-    platforms = with a.lib.platforms;
-      linux;
-    license = a.lib.licenses.mit;
-  };
-  passthru = {
-    updateInfo = {
-      downloadPage = "http://www.software-lab.de/down.html";
-    };
-  };
-}) x
-
diff --git a/pkgs/development/interpreters/picolisp/wrap.sh b/pkgs/development/interpreters/picolisp/wrap.sh
new file mode 100755
index 000000000000..c62f78d12e92
--- /dev/null
+++ b/pkgs/development/interpreters/picolisp/wrap.sh
@@ -0,0 +1,2 @@
+#!/usr/bin/env bash
+exec "PICOLISP" "LIB" "WRAPPED" "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c292f130c2a..9b977b346d35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3507,7 +3507,9 @@ let
 
   php_xcache = callPackage ../development/libraries/php-xcache { };
 
-  picolisp = callPackage ../development/interpreters/picolisp {};
+  picolisp = if system == "x86_64-linux" then picolisp64 else picolisp32;
+  picolisp64 =  callPackage ../development/interpreters/picolisp/64.nix {};
+  picolisp32 =  callPackage_i686 ../development/interpreters/picolisp/32.nix {};
 
   pltScheme = racket; # just to be sure
 
