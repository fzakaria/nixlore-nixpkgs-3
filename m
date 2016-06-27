From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] xcbuild: Add install phase
Date: Mon, 27 Jun 2016 01:44:16 +0000
Message-ID: <16540.patch.78c3acc2eee5@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540/commits/78c3acc2eee5510dfdebcab4e62b32a7f43930c4
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This phase is disabled for now but we can use it later.
---
 pkgs/development/tools/xcbuild/setup-hook.sh | 24 +++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/setup-hook.sh b/pkgs/development/tools/xcbuild/setup-hook.sh
index 72ffb7b128c5..0d38e2466b0d 100644
--- a/pkgs/development/tools/xcbuild/setup-hook.sh
+++ b/pkgs/development/tools/xcbuild/setup-hook.sh
@@ -1,15 +1,27 @@
-xcbuildPhase() {
-    runHook preConfigure
+xcbuildBuildPhase() {
+    export DSTROOT=$out
+
+    runHook preBuild
 
     echo "running xcodebuild"
 
-    xcodebuild
+    xcodebuild OTHER_CFLAGS="$NIX_CFLAGS_COMPILE" OTHER_LDFLAGS="$NIX_LDFLAGS" build
+
+    runHook postBuild
+}
+
+xcbuildInstallPhase () {
+    runHook preInstall
+
+    # not implemented
+    # xcodebuild install
 
-    runHook postConfigure
+    runHook postInstall
 }
 
-if [ -z "$dontUseXcbuild" -a -z "$configurePhase" ]; then
-    configurePhase=xcbuildPhase
+if [ -z "$dontUseXcbuild" ]; then
+    buildPhase=xcbuildBuildPhase
+    installPhase=xcbuildInstallPhase
 fi
 
 # if [ -d "*.xcodeproj" ]; then
