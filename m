From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] Move wrapOut to wrapper arguments, out of encyclopedia
Date: Sun, 12 Apr 2020 20:51:22 +0000
Message-ID: <85103.patch.8c74d6aae3ad@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/8c74d6aae3ad2193c604c35b6f4d3de863609f66
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  | 24 ++++++++++++++----------
 pkgs/top-level/all-packages.nix | 24 ++++++++++++++++++------
 2 files changed, 32 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 022fce03efe4..9bcbb011d6a5 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -35,6 +35,16 @@ let
     # TODO: Decide what to do when `linkPkg` is used here and the file
     # nix-support/propagated-build-inputs has different values per package
     linkByEnv ? {},
+    # If we want the wrapping to also include an environmental variable in
+    # out, we list here for every env var what path to add to the wrapper's
+    # values.
+    /*** example value ***
+    wrapOut ? {
+      XDG_DATA_DIRS = "$out/share";
+      PYTHONPATH = "$out/${pkgs.python3.sitePackages}";
+    },
+    */
+    wrapOut ? {},
   }:
   let
     # Where we keep general knowledge about known to be used environmental variables
@@ -44,12 +54,6 @@ let
       separators = {
         # XDG_DATA_DIRS = ":";
       };
-      # If we want the wrapping to also include an environmental variable in
-      # out, we list here for every env var what path to add to the wrapper's
-      # values.
-      wrapOut = {
-        XDG_DATA_DIRS = "$out/share";
-      };
       # If the `link` argument was supplied, we use the keys provided here as a
       # dictionary that defines where to symlink the files that the caller
       # wants to be symlinked as well, per env var. If a key shows up here and
@@ -230,15 +234,15 @@ let
       )
     )
       # Before calculating makeWrapperArgs, we need to add values to env vars
-      # according to encyclopedia.wrapOut:
+      # according to the `wrapOut` argument:
       (lib.attrsets.mapAttrs (
         name:
         values:
-        if builtins.hasAttr name encyclopedia.wrapOut && builtins.isList values then
-          if builtins.elem encyclopedia.wrapOut.${name} values then
+        if builtins.hasAttr name wrapOut && builtins.isList values then
+          if builtins.elem wrapOut.${name} values then
             values
           else
-            values ++ [encyclopedia.wrapOut.${name}]
+            values ++ [wrapOut.${name}]
         else
           values
       ) envInfo)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea6d2e744ef8..92a1cba3a097 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -661,9 +661,16 @@ in
 
   arandr-oldy-wrapped = callPackage ../tools/X11/arandr { };
 
-  arandr-newly-wrapped = wrapGApps (arandr-oldy-wrapped.override {
-    wrapGAppsHook = null;
-  }) { };
+  arandr-newly-wrapped = wrapGApps (
+    arandr-oldy-wrapped.override {
+      wrapGAppsHook = null;
+    }) {
+      wrapOut = {
+        XDG_DATA_DIRS = "$out/share";
+        PYTHONPATH = "$out/${python3.sitePackages}";
+      };
+    }
+  ;
 
   inherit (callPackages ../servers/nosql/arangodb {
     stdenv = gcc8Stdenv;
@@ -21219,12 +21226,17 @@ in
   picard-oldy-wrapped = callPackage ../applications/audio/picard { };
 
   picard-newly-wrapped = wrapGeneric (
-    (picard-oldy-wrapped.override {
+    picard-oldy-wrapped.override {
       qt5 = qt5 // {
         wrapQtAppsHook = null;
       };
-    })
-  ) { };
+    }) {
+      wrapOut = {
+        XDG_DATA_DIRS = "$out/share";
+        PYTHONPATH = "$out/${python3.sitePackages}";
+      };
+    }
+  ;
 
   picocom = callPackage ../tools/misc/picocom {
     inherit (darwin.apple_sdk.frameworks) IOKit;
