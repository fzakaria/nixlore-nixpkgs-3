From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bundlerEnv: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 16:58:57 +0000
Message-ID: <595670.patch.054fbcb7b1ca@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/054fbcb7b1ca6249a4fab4decc6142584888efc0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundled-common/default.nix   | 47 +++++++++++++------
 .../ruby-modules/bundler-env/default.nix      | 22 ++++++---
 2 files changed, 48 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 75acf01e5df3..2654554540c4 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -114,14 +114,20 @@ let
   # We have to normalize the Gemfile.lock, otherwise bundler tries to be
   # helpful by doing so at run time, causing executables to immediately bail
   # out. Yes, I'm serious.
-  confFiles = runCommand "gemfile-and-lockfile" { } ''
-    mkdir -p $out
-    ${maybeCopyAll mainGemName}
-    cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
-    cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
+  confFiles =
+    runCommand "gemfile-and-lockfile"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out
+        ${maybeCopyAll mainGemName}
+        cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
+        cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
 
-    ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") extraConfigPaths}
-  '';
+        ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") extraConfigPaths}
+      '';
 
   buildGem =
     name: attrs:
@@ -185,6 +191,9 @@ let
 
           nativeBuildInputs = [ makeBinaryWrapper ];
 
+          strictDeps = true;
+          __structuredAttrs = true;
+
           dontUnpack = true;
 
           buildPhase = ''
@@ -221,6 +230,8 @@ let
           in
           stdenv.mkDerivation {
             name = "${pname'}-interactive-environment";
+            strictDeps = true;
+            __structuredAttrs = true;
             nativeBuildInputs = [
               wrappedRuby
               basicEnv
@@ -243,13 +254,21 @@ let
 
   basicEnv =
     if copyGemFiles then
-      runCommand name' (basicEnvArgs // { __structuredAttrs = true; }) ''
-        mkdir -p $out
-        for i in $paths; do
-          ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
-        done
-        eval "$postBuild"
-      ''
+      runCommand name'
+        (
+          basicEnvArgs
+          // {
+            __structuredAttrs = true;
+            strictDeps = true;
+          }
+        )
+        ''
+          mkdir -p $out
+          for i in $paths; do
+            ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
+          done
+          eval "$postBuild"
+        ''
     else
       buildEnv basicEnvArgs;
 in
diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index 614c4719baca..58ac3e4d7c94 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -102,12 +102,20 @@ else
     };
   in
   if copyGemFiles then
-    runCommand basicEnv.name (bundlerEnvArgs // { __structuredAttrs = true; }) ''
-      mkdir -p $out
-      for i in $paths; do
-        ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
-      done
-      eval "$postBuild"
-    ''
+    runCommand basicEnv.name
+      (
+        bundlerEnvArgs
+        // {
+          __structuredAttrs = true;
+          strictDeps = true;
+        }
+      )
+      ''
+        mkdir -p $out
+        for i in $paths; do
+          ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
+        done
+        eval "$postBuild"
+      ''
   else
     buildEnv bundlerEnvArgs
