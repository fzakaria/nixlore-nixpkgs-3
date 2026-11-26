From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] dart: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 14:41:18 +0000
Message-ID: <593662.patch.474d27498ec6@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/474d27498ec6b7256a751790d7581070f644dd45
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144118.OLN6WVm8c1PgLpNjyOgcYEyfT00nx7sOmBrBtvLMx2U@z>

---
 pkgs/development/compilers/dart/default.nix | 27 +++++++++++++++------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 4df193283938..a410c23a2de2 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ unzip ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -64,18 +66,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  __structuredAttrs = true;
+
   passthru = {
     fetchGitHashesScript = ./fetch-git-hashes.py;
     updateScript = ./update.sh;
     tests = {
-      testCreate = runCommand "dart-test-create" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
-        PROJECTNAME="dart_test_project"
-        dart create --no-pub $PROJECTNAME
+      testCreate =
+        runCommand "dart-test-create"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          ''
+            PROJECTNAME="dart_test_project"
+            dart create --no-pub $PROJECTNAME
 
-        [[ -d $PROJECTNAME ]]
-        [[ -f $PROJECTNAME/bin/$PROJECTNAME.dart ]]
-        touch $out
-      '';
+            [[ -d $PROJECTNAME ]]
+            [[ -f $PROJECTNAME/bin/$PROJECTNAME.dart ]]
+            touch $out
+          '';
 
       testCompile =
         runCommand "dart-test-compile"
@@ -87,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
               cctools
               darwin.sigtool
             ];
+            strictDeps = true;
+            __structuredAttrs = true;
           }
           ''
             HELLO_MESSAGE="Hello, world!"
