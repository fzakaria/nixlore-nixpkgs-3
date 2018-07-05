From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] stage: move build support to its own setup hook
Date: Thu, 05 Jul 2018 15:56:26 +0000
Message-ID: <43074.patch.eafd78b262af@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/eafd78b262af8c443842f3a36ddc75f1f12ad7ee
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to use some of the setup hooks in trivial
builders.
---
 pkgs/build-support/default.nix             | 12 ++++++
 pkgs/build-support/setup-hooks/default.nix | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            | 40 -------------------
 pkgs/top-level/stage.nix                   |  6 +--
 4 files changed, 60 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/build-support/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/default.nix

diff --git a/pkgs/build-support/default.nix b/pkgs/build-support/default.nix
new file mode 100644
index 000000000000..95cfc870a385
--- /dev/null
+++ b/pkgs/build-support/default.nix
@@ -0,0 +1,12 @@
+{ lib, stdenv, stdenvNoCC, lndir }:
+
+let
+  trivialBuilders = import ./trivial-builders.nix {
+    inherit lib stdenv stdenvNoCC lndir;
+  };
+
+  setupHooks = import ./setup-hooks {
+    inherit (trivialBuilders) makeSetupHook writeScript;
+  };
+
+in trivialBuilders // setupHooks
diff --git a/pkgs/build-support/setup-hooks/default.nix b/pkgs/build-support/setup-hooks/default.nix
new file mode 100644
index 000000000000..529f3ff3d7f2
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/default.nix
@@ -0,0 +1,45 @@
+{ makeSetupHook, writeScript }:
+
+rec {
+
+  makeWrapper = makeSetupHook { deps = [ dieHook ]; } ./make-wrapper.sh;
+
+  ensureNewerSourcesHook = { year }: makeSetupHook {}
+    (writeScript "ensure-newer-sources-hook.sh" ''
+      postUnpackHooks+=(_ensureNewerSources)
+      _ensureNewerSources() {
+        find "$sourceRoot" '!' -newermt '${year}-01-01' \
+          -exec touch -h -d '${year}-01-02' '{}' '+'
+      }
+    '');
+
+  # Zip file format only allows times after year 1980, which makes
+  # e.g. Python wheel building fail with: ValueError: ZIP does not
+  # support timestamps before 1980
+  ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
+
+  dieHook = makeSetupHook {} ./die.sh;
+
+  ld-is-cc-hook = makeSetupHook { name = "ld-is-cc-hook"; } ./ld-is-cc-hook.sh;
+
+  setJavaClassPath = makeSetupHook { } ./set-java-classpath.sh;
+
+  fixDarwinDylibNames = makeSetupHook { } ./fix-darwin-dylib-names.sh;
+
+  keepBuildTree = makeSetupHook { } ./keep-build-tree.sh;
+
+  enableGCOVInstrumentation = makeSetupHook { }
+    ./enable-coverage-instrumentation.sh;
+
+  findXMLCatalogs = makeSetupHook { } ./find-xml-catalogs.sh;
+
+  separateDebugInfo = makeSetupHook { } ./separate-debug-info.sh;
+
+  setupDebugInfoDirs = makeSetupHook { } ./setup-debug-info-dirs.sh;
+
+  useOldCXXAbi = makeSetupHook { } ./use-old-cxx-abi.sh;
+
+  pruneLibtoolFiles = makeSetupHook { name = "prune-libtool-files"; }
+    ./prune-libtool-files.sh;
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31eba454ec7d..d41c85ddbbb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -69,19 +69,6 @@ with pkgs;
     { name = "auto-patchelf-hook"; deps = [ file ]; }
     ../build-support/setup-hooks/auto-patchelf.sh;
 
-  ensureNewerSourcesHook = { year }: makeSetupHook {}
-    (writeScript "ensure-newer-sources-hook.sh" ''
-      postUnpackHooks+=(_ensureNewerSources)
-      _ensureNewerSources() {
-        '${findutils}/bin/find' "$sourceRoot" \
-          '!' -newermt '${year}-01-01' -exec touch -h -d '${year}-01-02' '{}' '+'
-      }
-    '');
-
-  # Zip file format only allows times after year 1980, which makes e.g. Python wheel building fail with:
-  # ValueError: ZIP does not support timestamps before 1980
-  ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
-
   updateAutotoolsGnuConfigScriptsHook = makeSetupHook
     { substitutions = { gnu_config = gnu-config;}; }
     ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
@@ -107,8 +94,6 @@ with pkgs;
 
   diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
 
-  dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
-
   digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox { };
 
   # go 1.9 pin until https://github.com/moby/moby/pull/35739
@@ -294,9 +279,6 @@ with pkgs;
     inherit url;
   };
 
-  ld-is-cc-hook = makeSetupHook { name = "ld-is-cc-hook"; }
-    ../build-support/setup-hooks/ld-is-cc-hook.sh;
-
   libredirect = callPackage ../build-support/libredirect { };
 
   madonctl = callPackage ../applications/misc/madonctl { };
@@ -310,9 +292,6 @@ with pkgs;
       inherit contents compressor prepend;
     };
 
-  makeWrapper = makeSetupHook { deps = [ dieHook ]; }
-                              ../build-support/setup-hooks/make-wrapper.sh;
-
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
     callPackage ../build-support/kernel/modules-closure.nix {
       inherit kernel firmware rootModules allowMissing;
@@ -324,9 +303,6 @@ with pkgs;
 
   pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
 
-  pruneLibtoolFiles = makeSetupHook { name = "prune-libtool-files"; }
-    ../build-support/setup-hooks/prune-libtool-files.sh;
-
   closureInfo = callPackage ../build-support/closure-info.nix { };
 
   setupSystemdUnits = callPackage ../build-support/setup-systemd-units.nix { };
@@ -353,14 +329,6 @@ with pkgs;
 
   inherit (lib.systems) platforms;
 
-  setJavaClassPath = makeSetupHook { } ../build-support/setup-hooks/set-java-classpath.sh;
-
-  fixDarwinDylibNames = makeSetupHook { } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
-
-  keepBuildTree = makeSetupHook { } ../build-support/setup-hooks/keep-build-tree.sh;
-
-  enableGCOVInstrumentation = makeSetupHook { } ../build-support/setup-hooks/enable-coverage-instrumentation.sh;
-
   makeGCOVReport = makeSetupHook
     { deps = [ pkgs.lcov pkgs.enableGCOVInstrumentation ]; }
     ../build-support/setup-hooks/make-coverage-analysis-report.sh;
@@ -368,18 +336,10 @@ with pkgs;
   # intended to be used like nix-build -E 'with <nixpkgs> {}; enableDebugging fooPackage'
   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
 
-  findXMLCatalogs = makeSetupHook { } ../build-support/setup-hooks/find-xml-catalogs.sh;
-
   wrapGAppsHook = makeSetupHook {
     deps = [ gnome3.dconf.lib gnome3.gtk librsvg makeWrapper ];
   } ../build-support/setup-hooks/wrap-gapps-hook.sh;
 
-  separateDebugInfo = makeSetupHook { } ../build-support/setup-hooks/separate-debug-info.sh;
-
-  setupDebugInfoDirs = makeSetupHook { } ../build-support/setup-hooks/setup-debug-info-dirs.sh;
-
-  useOldCXXAbi = makeSetupHook { } ../build-support/setup-hooks/use-old-cxx-abi.sh;
-
   ical2org = callPackage ../tools/misc/ical2org {};
 
   iconConvTools = callPackage ../build-support/icon-conv-tools {};
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index c209b05b09c5..952d11f3afb9 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -64,8 +64,8 @@ let
       stdenvAdapters = res;
     };
 
-  trivialBuilders = self: super:
-    import ../build-support/trivial-builders.nix {
+  buildSupport = self: super:
+    import ../build-support {
       inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.xorg) lndir;
     };
 
@@ -149,7 +149,7 @@ let
     stdenvBootstappingAndPlatforms
     platformCompat
     stdenvAdapters
-    trivialBuilders
+    buildSupport
     splice
     allPackages
     extraPkgs
