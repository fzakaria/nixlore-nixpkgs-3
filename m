From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] Make more stuff work
Date: Sun, 12 Apr 2020 20:50:57 +0000
Message-ID: <85103.patch.112882f6ed8a@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/112882f6ed8a98d355b86f9085d1247c8aee2e98
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix                | 23 ++++++++++++++++---
 .../gsettings-desktop-schemas/default.nix     |  3 +++
 pkgs/development/libraries/gtk/3.x.nix        |  3 +++
 pkgs/top-level/all-packages.nix               |  9 ++++----
 4 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 808345f510b1..f8025787da53 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -10,6 +10,11 @@ let
     extraMakeWrapperArgs ? ""
   }:
   let
+    # Where we keep information about every environmental variable and the
+    # separator between it's values
+    encyclopedia_of_separators = {
+      XDG_DATA_DIRS = ":";
+    };
     # recursive function that goes deep through the dependency graph of a given
     # list of packages and creates a list of all buildInputs they all depend
     # on. The 2nd argument pkgsFound is used internally and it's expected to be
@@ -48,8 +53,20 @@ let
         value
       ) pkg.propagateEnv)
     ) envPkgs;
-    envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
-    # envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
+    # envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
+    envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
+    # envInfoFolded_ = builtins.trace "envInfoFolded is ${(builtins.toJSON envInfoFolded)}" envInfoFolded;
+    # TODO: add here also this build's $out /share (e.g) to $out
+    makeWrapperArgs = lib.attrsets.mapAttrsToList (
+      key:
+      value:
+      (let 
+        sep = encyclopedia_of_separators.${key};
+      in 
+        "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
+      )
+    ) envInfoFolded;
+    # makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
   in
   buildEnv {
     name = "runtime-env";
@@ -57,7 +74,7 @@ let
 
     buildInputs = [ jq ];
     postBuild = ''
-      printf '%s\n' ${builtins.concatStringsSep " " envInfo_}
+      printf '%s\n' '${builtins.concatStringsSep " " makeWrapperArgs_}'
       exit 1
     '';
   };
diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
index a23027946a49..198a653c26e6 100644
--- a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
+++ b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome3.updateScript { packageName = "gsettings-desktop-schemas"; };
+    propagateEnv = {
+      XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
+    };
   };
 
   # meson installs the schemas to share/glib-2.0/schemas
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index fc3d79891e44..4f9e3ffc6889 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -189,6 +189,9 @@ stdenv.mkDerivation rec {
       packageName = "gtk+";
       attrPath = "gtk3";
     };
+    propagateEnv = {
+      XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
+    };
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2d6eb1de35c..de65b278675e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -147,10 +147,6 @@ in
 
   buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
 
-  wrapWithRuntimeDeps = callPackage ../build-support/neowrap.nix { }; # not actually a package
-
-  somthing-else = wrapWithRuntimeDeps mutt { };
-
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
@@ -665,6 +661,9 @@ in
 
   arandr = callPackage ../tools/X11/arandr { };
 
+  arandr-newly-unwrapped = arandr.override { wrapGAppsHook = null; };
+  arandr-newly-wrapped = wrapWithEnv [ arandr-newly-unwrapped ] { };
+
   inherit (callPackages ../servers/nosql/arangodb {
     stdenv = gcc8Stdenv;
   }) arangodb_3_3 arangodb_3_4 arangodb_3_5;
@@ -22278,6 +22277,8 @@ in
 
   wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
 
+  wrapWithEnv = callPackage ../build-support/neowrap.nix { }; # not actually a package
+
   neovim-unwrapped = callPackage ../applications/editors/neovim {
     lua =
       # neovim doesn't work with luajit on aarch64: https://github.com/neovim/neovim/issues/7879
