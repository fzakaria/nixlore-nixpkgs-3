From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cheer ofborg
Date: Tue, 28 Apr 2020 18:47:07 +0000
Message-ID: <86244.patch.6436edbae137@nixpkgs.nixlore.dev>
In-Reply-To: <86244@nixpkgs.nixlore.dev>
References: <86244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86244/commits/6436edbae137bd3729054a0c09733336352fd706
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/suites/graaljs/graaljs.nix   | 14 ++++++++++----
 .../graalvm/suites/graalpython/graalpython.nix     |  8 ++++++++
 pkgs/top-level/all-packages.nix                    |  1 +
 3 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix b/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix
index 478c81d6ab78..53d56edc6cc4 100644
--- a/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix
+++ b/pkgs/development/compilers/graalvm/suites/graaljs/graaljs.nix
@@ -107,7 +107,7 @@ in stdenv.mkDerivation rec {
     ]}
 
     ## GRAAL-JS ##
-
+    cd graal-js
     cp ${ ./build-js.xml } build.xml
     ant js-launcher
     ant js-factory
@@ -143,7 +143,7 @@ in stdenv.mkDerivation rec {
       "$out/jre/languages/js/icu4j.jar"
     ]}
 
-   export IMAGE_CLASSPATH=''${TRUFFLE_JARS-}:${builtins.concatStringsSep ":" [
+    export IMAGE_CLASSPATH=''${TRUFFLE_JARS-}:${builtins.concatStringsSep ":" [
      "${graalvm}/jre/languages/regex/tregex.jar"
      "${graalvm}/jre/lib/graalvm/launcher-common.jar"
      "${graalvm}/jre/lib/graal/graal-compiler-match-processor.jar"
@@ -157,7 +157,7 @@ in stdenv.mkDerivation rec {
      "${graalvm}/jre/lib/truffle/truffle-dsl-processor.jar"
      "${graalvm}/jre/lib/boot/graal-sdk.jar"
      "${graalvm}/jre/lib/ext/nashorn.jar"
-   ]}
+    ]}
 
     native-image -cp $out/jre/languages/js:$IMAGE_CLASSPATH \
       -J-Xmx3G -H:MaxRuntimeCompileMethods=9000 \
@@ -190,5 +190,11 @@ in stdenv.mkDerivation rec {
     # {builtins.concatStringsSep ";" (builtins.map (x: "cp -rf {x.jar} $out/jre/languages/js/{x.name}.jar") mavenDeps)}
   '';
 
-  dontStrip = true;
+  meta = with stdenv.lib; {
+    homepage = https://github.com/graalvm/graaljs;
+    description = "A ECMAScript 2020 compliant Javascript implementation built on GraalVM";
+    license = licenses.upl;
+    maintainers = with maintainers; [ hlolli ];
+    platforms = [ "x86_64-linux" ];
+  };
 }
diff --git a/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix b/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
index 606bec2d4909..14cf43b4faa7 100644
--- a/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
+++ b/pkgs/development/compilers/graalvm/suites/graalpython/graalpython.nix
@@ -111,4 +111,12 @@ in stdenv.mkDerivation rec {
     ln -s $out/jre/languages/python/bin/graalpython $out/bin/graalpython
     ln -s $out/jre/languages/python/lib/* $out/lib
   '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/graalvm/graalpython;
+    description = "A Python 3 implementation built on GraalVM";
+    license = licenses.upl;
+    maintainers = with maintainers; [ hlolli ];
+    platforms = [ "x86_64-linux" ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc6f88600e0c..3911bcc74b0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8712,6 +8712,7 @@ in
   jre_headless = jre8_headless;
 
   inherit (callPackages ../development/compilers/graalvm/community-edition.nix { }) graalvm8Packages;
+  graalvm8 = graalvm8Packages.sdk;
 
   inherit (callPackages ../development/compilers/graalvm/enterprise-edition.nix { })
     graalvm8-ee
