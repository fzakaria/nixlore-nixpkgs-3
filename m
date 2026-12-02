From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isabelle: 2025-2 -> 2026
Date: Wed, 02 Dec 2026 22:02:39 +0000
Message-ID: <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/7697ffb258b10a09e96dc74282261dae4f5e7cf8
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 109 +++++++++------------------
 1 file changed, 36 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 277fa5e14b7d..5628a128c56f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -8,15 +8,13 @@
   gcc14Stdenv,
   coreutils,
   net-tools,
-  openjdk21,
+  openjdk25,
   scala_3,
   polyml,
   verit,
   vampire,
   eprover-ho,
   cvc5,
-  libpoly,
-  symfpu,
   csdp,
   rlwrap,
   perl,
@@ -26,13 +24,12 @@
   desktopToDarwinBundle,
   isabelle-components,
   symlinkJoin,
-  fetchhg,
   electron,
   writableTmpDirAsHomeHook,
 }:
 
 let
-  java = openjdk21;
+  java = openjdk25;
 
   platforms = {
     x86_64-linux = "x86_64-linux";
@@ -46,7 +43,7 @@ let
   # so we pin polyml to the exact commit that upstream isabelle uses
   polyml' = polyml.overrideAttrs {
     pname = "polyml-for-isabelle";
-    version = "2025-1";
+    version = "2026";
 
     src = fetchFromGitHub {
       owner = "polyml";
@@ -61,6 +58,10 @@ let
       "--disable-shared"
     ];
     buildFlags = [ "compiler" ];
+
+    postInstall = ''
+      echo "ba433f9b-1286-450a-afb6-53f49be54d33" > $out/bin/poly.uuid
+    '';
   };
 
   # Isabelle uses a branch of vampire that is not in the normal release line
@@ -93,78 +94,44 @@ let
         ];
       });
 
-  sha1 = stdenv.mkDerivation {
-    pname = "isabelle-sha1";
-    version = "2024";
-
-    src = fetchhg {
-      url = "https://isabelle.sketis.net/repos/sha1";
-      rev = "0ce12663fe76";
-      hash = "sha256-DB/ETVZhbT82IMZA97TmHG6gJcGpFavxDKDTwPzIF80=";
+  cvc5' = cvc5.overrideAttrs (old: {
+    version = "1.3.4";
+    src = fetchFromGitHub {
+      owner = "cvc5";
+      repo = "cvc5";
+      tag = "cvc5-1.3.4";
+      hash = "sha256-PZcOArSTyJzyd2DKT8K0aFC4RlVXgTCnkoU0f08KPfY=";
     };
-
-    buildPhase = ''
-      CFLAGS="-fPIC -I."
-      LDFLAGS="-fPIC -shared"
-      $CC $CFLAGS -c sha1.c -o sha1.o
-      $CC $LDFLAGS sha1.o -o libsha1.so
-    '';
-
-    installPhase = ''
-      mkdir -p $out/lib
-      cp libsha1.so $out/lib/
-    '';
-  };
-
-  cvc5' =
-    (cvc5.override {
-      libpoly = libpoly.overrideAttrs {
-        version = "0.2.0";
-        __intentionallyOverridingVersion = true;
-      };
-      symfpu = symfpu.overrideAttrs {
-        version = "0-unstable-2019-05-17";
-        __intentionallyOverridingVersion = true;
-      };
-    }).overrideAttrs
-      (old: {
-        version = "1.2.0";
-        src = fetchFromGitHub {
-          owner = "cvc5";
-          repo = "cvc5";
-          tag = "cvc5-1.2.0";
-          hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
-        };
-        patches = (old.patches or [ ]) ++ [
-          (fetchpatch {
-            url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
-            hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
-          })
-        ];
-      });
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
+        hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
+      })
+    ];
+  });
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
-  version = "2025-2";
+  version = "2026";
 
   dirname = "Isabelle${finalAttrs.version}";
 
   src =
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
-        url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_macos.tar.gz";
-        hash = "sha256-jxh0luKV8WmVLpRHRa+eSuAMnBzS7UytvPfYmOREkT4=";
+        url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_macos_arm.tar.gz";
+        hash = "sha256-ckTlltRO6fu4uYjvKZBHSzOF+kp+wTQ4Z7IkoTtt3Cg=";
       }
     else if stdenv.hostPlatform.isx86 then
       fetchurl {
         url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_linux.tar.gz";
-        hash = "sha256-ogpQe8fBJw2L6WqfP77AY0U4d4nS3CxNPfYmDUe/szw=";
+        hash = "sha256-hYyZWzIhazh2vzlcO+hDFH0fHu5AS8bJWNdTTuM15I0=";
       }
     else
       fetchurl {
         url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_linux_arm.tar.gz";
-        hash = "sha256-ZQqWabSgh2da+zQpTYLe0vBwTUfVgN2e1FzdyfF2S90=";
+        hash = "sha256-7fsWcNi9+kJIiCnKA3nCGbh0oedUg0DJlR/9IlDaWn8=";
       };
 
   nativeBuildInputs = [
@@ -196,11 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.dirname}${lib.optionalString stdenv.hostPlatform.isDarwin ".app"}";
 
-  # The z3 version isabelle uses is only built for x86_64
-  # even though it can work on apple-silicon with rosetta, leave this up to the user
-  # TODO: revert me to be on all platforms but aarch64-linux on Isabelle2026
-  # They managed to rebuild z3 for aarch64-darwin for Isabelle2026
-  doCheck = stdenv.hostPlatform.isx86_64;
+  # The z3 version isabelle uses is built for x86_64 and macOS
+  doCheck = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isDarwin;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
   postUnpack = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -269,9 +233,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'cmd.add("/usr/bin/env");' "" \
       --replace-fail 'cmd.add("bash");' "cmd.add(\"$SHELL\");"
 
-    substituteInPlace src/Pure/General/sha1.ML \
-      --replace-fail '"$ML_HOME/" ^ (if ML_System.platform_is_windows then "sha1.dll" else "libsha1.so")' '"${sha1}/lib/libsha1.so"'
-
     rm -r heaps
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -319,7 +280,7 @@ stdenv.mkDerivation (finalAttrs: {
       ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
     done
     echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/maven2/org/scala-lang/scala3-interfaces/${scala_3.version}/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/maven2/org/scala-lang/scala3-compiler_3/${scala_3.version}/scala3-compiler_3-${scala_3.version}.jar:./contrib/flatlaf-3.6.2/lib/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
+    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/maven2/org/scala-lang/scala3-interfaces/${scala_3.version}/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/maven2/org/scala-lang/scala3-compiler_3/${scala_3.version}/scala3-compiler_3-${scala_3.version}.jar:./contrib/flatlaf-3.7.2/lib/flatlaf-3.7.2-no-natives.jar" "''${ARGS[@]}"
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
@@ -342,7 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # icon
     mkdir -p "$out/share/icons/hicolor/isabelle/apps"
-    cp "$out/share/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+    cp "$out/${finalAttrs.passthru.homeDir}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
 
     runHook postInstall
   '';
@@ -363,17 +324,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    homeDir =
+      "share/${finalAttrs.dirname}"
+      + lib.optionalString stdenv.hostPlatform.isDarwin "/Contents/Resources";
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
     vampire = vampire';
     polyml = polyml';
     cvc5 = cvc5';
-    sha1 = sha1;
     withComponents =
       f:
       let
         isabelle = finalAttrs.finalPackage;
-        base = "$out/share/${isabelle.dirname}";
+        base = "$out/${isabelle.homeDir}";
         components = f isabelle-components;
       in
       symlinkJoin {
@@ -385,9 +348,9 @@ stdenv.mkDerivation (finalAttrs: {
 
           cd ${base}
           rm bin/*
-          cp ${isabelle}/share/${isabelle.dirname}/bin/* bin/
+          cp ${isabelle}/${isabelle.homeDir}/bin/* bin/
           rm etc/components
-          cat ${isabelle}/share/${isabelle.dirname}/etc/components > etc/components
+          cat ${isabelle}/${isabelle.homeDir}/etc/components > etc/components
 
           export HOME=$TMP
           bin/isabelle install $out/bin
