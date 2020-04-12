From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] Test and make picard work as well with new features
Date: Sun, 12 Apr 2020 20:51:17 +0000
Message-ID: <85103.patch.270ffc2c785f@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/270ffc2c785f62b888f2376c33102f7e78036ece
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  | 10 +++++++---
 pkgs/top-level/all-packages.nix | 11 ++++++-----
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 4f856220deb0..8dffd4eadf6d 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -2,6 +2,7 @@
 , symlinkJoin
 , makeWrapper
 , lndir
+, pkgs
 , extraPkgsByOverride ? []
 }:
 
@@ -21,11 +22,13 @@ let
       XDG_DATA_DIRS = "link";
       # Tells the builder to simply link all the files of a package that
       # propagets this env var. Note that this may affect closure size of the
-      # result as every pkg's `out` is chosen unconditionally. Useful for
+      # result as every pkg's all outputs are used unconditionally. Useful for
       # python / other languages wrappings
       GI_TYPELIB_PATH = "linkPkg";
     },
     */
+    # TODO: Decide what to do when `linkPkg` is used here and the file
+    # nix-support/propagated-build-inputs has different values per package
     linkByEnv ? {},
   }:
   let
@@ -49,6 +52,8 @@ let
       linkPaths = {
         XDG_DATA_DIRS = "$out/share";
         GI_TYPELIB_PATH = "$out/lib/girepository-1.0";
+        QT_PLUGIN_PATH = "$out/${pkgs.qt5.qtbase.qtPluginPrefix}";
+        QML2_IMPORT_PATH = "$out/${pkgs.qt5.qtbase.qtQmlPrefix}";
       };
       # If you want an environment variable to have a single value and that's it,
       # put it here:
@@ -139,8 +144,7 @@ let
                 {
                   linkType = "pkg";
                   linkTo = "$out";
-                  # "out" is not always the default
-                  linkFrom = pkg.out;
+                  linkFrom = pkg;
                 }
             else
               abort "neowrap.nix: I was requested to symlink paths of propagated environment for env var `${name}` but I don't know where to put these files as they are not in my encyclopedia"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2a1f4080147..98414a12966f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21197,14 +21197,15 @@ in
 
   picard-oldy-wrapped = callPackage ../applications/audio/picard { };
 
-  picard-newly-unwrapped = (picard-oldy-wrapped.override {
+  picard-newly-wrapped = wrapGeneric (
+    (picard-oldy-wrapped.override {
     qt5 = qt5 // {
       wrapQtAppsHook = null;
     };
-  }).overrideAttrs(oldAttrs: {
-    preFixup = "";
-  });
-  picard-newly-wrapped = wrapGeneric picard-newly-unwrapped {};
+    }).overrideAttrs(oldAttrs: {
+      preFixup = "";
+    })
+  ) { };
 
   picocom = callPackage ../tools/misc/picocom {
     inherit (darwin.apple_sdk.frameworks) IOKit;
