From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] darwin.codesign: cleanup
Date: Sun, 08 Apr 2018 23:55:42 +0000
Message-ID: <38624.patch.9961c6ec59d4@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/9961c6ec59d49cae4ff6dcea2e5db6ce3782eba2
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-packages.nix | 47 +++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 721619448f6b..2ac6328369cd 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -2,19 +2,6 @@
 
 let
   apple-source-releases = callPackage ../os-specific/darwin/apple-source-releases { };
-
-
-  codesign = drv: runCommand "codesign" {
-    nativeBuildInputs = [apple-source-releases.security_systemkeychain];
-  } ''
-    mkdir -p $out/bin
-    for bin in ${drv}/bin/*; do
-      cp $bin $out/bin
-    done
-    for bin in $out/bin/*; do
-      codesign -s ${config.codesign_identity or "nixpkgs"} $bin
-    done
-  '';
 in
 
 (apple-source-releases // {
@@ -82,8 +69,34 @@ in
 
   darling = callPackage ../os-specific/darwin/darling/default.nix { };
 
-  # sign some things that need signatures to work
-  gdb = codesign pkgs.gdb;
-  lldb = codesign pkgs.lldb;
-  dtrace = codesign apple-source-releases.dtrace-xcode;
+  codesign = drv: if builtins.hasAttr "keychain" config then
+    (runCommand "codesign" {
+      nativeBuildInputs = [
+        apple-source-releases.security_systemkeychain
+        darwin.cctools
+        darwin.security_tool
+      ];
+    } ''
+    IDENTITY=${config.keychain.identity}
+    PASS=${config.keychain.password}
+    export HOME=$PWD
+    mkdir -p $PWD/Library/Keychains
+    cp ${config.keychain.file} $PWD/Library/Keychains
+    KEYCHAIN=$(basename $PWD/Library/Keychains/*)
+    security unlock-keychain -p $PASS $KEYCHAIN
+    security set-keychain-settings -u $PWD/Library/Keychains/$KEYCHAIN
+    security find-identity -s codesigning $KEYCHAIN
+
+    mkdir -p $out/bin
+    for bin in ${drv}/bin/*; do
+      cp $bin $out/bin
+    done
+    for bin in $out/bin/*; do
+      codesign --sign $IDENTITY \
+               --keychain $KEYCHAIN \
+               $bin
+    done
+
+    security lock-keychain $KEYCHAIN
+  '') else drv;
 })
