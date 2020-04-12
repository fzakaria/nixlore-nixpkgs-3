From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] Add more passthrus and make basic functionality work
Date: Sun, 12 Apr 2020 20:50:58 +0000
Message-ID: <85103.patch.9893944c7965@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/9893944c7965373227277ded38d1c2b0c72dc84e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem now is that wrapGAppsHook is smarter - it knows about
packages that need certain search directories even if they are not in
the dependency tree.
---
 pkgs/build-support/neowrap.nix                | 20 ++++++++++---------
 pkgs/development/libraries/atk/default.nix    |  3 +++
 pkgs/development/libraries/dconf/default.nix  |  3 +++
 .../libraries/gdk-pixbuf/default.nix          |  3 +++
 .../gobject-introspection/default.nix         |  3 +++
 .../gsettings-desktop-schemas/default.nix     |  1 +
 pkgs/development/libraries/gtk/3.x.nix        |  1 +
 pkgs/development/libraries/gvfs/default.nix   |  3 +++
 .../development/libraries/librsvg/default.nix |  4 ++++
 pkgs/development/libraries/pango/default.nix  |  3 +++
 pkgs/top-level/all-packages.nix               |  4 ++--
 11 files changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index f8025787da53..0ee518413c42 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -1,6 +1,7 @@
 { lib
-, buildEnv
+, symlinkJoin
 , jq
+, makeWrapper
 }:
 
 pkgList:
@@ -11,9 +12,9 @@ let
   }:
   let
     # Where we keep information about every environmental variable and the
-    # separator between it's values
+    # separator between it's values, the default value used is `:`
     encyclopedia_of_separators = {
-      XDG_DATA_DIRS = ":";
+      # XDG_DATA_DIRS = ":";
     };
     # recursive function that goes deep through the dependency graph of a given
     # list of packages and creates a list of all buildInputs they all depend
@@ -61,21 +62,22 @@ let
       key:
       value:
       (let 
-        sep = encyclopedia_of_separators.${key};
+        sep = encyclopedia_of_separators.${key} or ":";
       in 
         "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
     ) envInfoFolded;
-    # makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
+    makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
   in
-  buildEnv {
+  symlinkJoin {
     name = "runtime-env";
     paths = pkgList;
 
-    buildInputs = [ jq ];
+    buildInputs = [ jq makeWrapper ];
     postBuild = ''
-      printf '%s\n' '${builtins.concatStringsSep " " makeWrapperArgs_}'
-      exit 1
+      for i in $out/bin/*; do
+        wrapProgram "$i" ${(builtins.concatStringsSep " " makeWrapperArgs_)}
+      done
     '';
   };
 in
diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
index 400ddd512595..a7e7fda2b558 100644
--- a/pkgs/development/libraries/atk/default.nix
+++ b/pkgs/development/libraries/atk/default.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+    };
   };
 
   meta = {
diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index 8c3a2965484f..cf462ae3fec9 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GIO_EXTRA_MODULES = "%out%/lib/gio/modules";
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index b45b578eac0e..95b39d1d2fd8 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -98,6 +98,9 @@ in stdenv.mkDerivation rec {
 
     # gdk_pixbuf_moduledir variable from gdk-pixbuf-2.0.pc
     moduleDir = "lib/gdk-pixbuf-2.0/2.10.0/loaders";
+    propagateEnv = {
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index b9303bd5731e..aec0ce92a78d 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
index 198a653c26e6..661ef54c0e40 100644
--- a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
+++ b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript { packageName = "gsettings-desktop-schemas"; };
     propagateEnv = {
       XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 4f9e3ffc6889..ca08d1334d16 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation rec {
     };
     propagateEnv = {
       XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
index 1caed4cacf7a..d734315868ca 100644
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -120,6 +120,9 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GIO_EXTRA_MODULES = "%out%/lib/gio/modules"
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 911286efb7fc..9232b612b8b8 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GDK_PIXBUF_MODULE_FILE = "%out%/lib/${gdk-pixbuf.moduleDir}/loaders.cache";
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 358ae3df9911..28bc5f3bfdc2 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -54,6 +54,9 @@ in stdenv.mkDerivation rec {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
+    propagateEnv = {
+      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+    };
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de65b278675e..8659e9ae56f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -662,7 +662,7 @@ in
   arandr = callPackage ../tools/X11/arandr { };
 
   arandr-newly-unwrapped = arandr.override { wrapGAppsHook = null; };
-  arandr-newly-wrapped = wrapWithEnv [ arandr-newly-unwrapped ] { };
+  arandr-newly-wrapped = wrapGeneric [ arandr-newly-unwrapped ] { };
 
   inherit (callPackages ../servers/nosql/arangodb {
     stdenv = gcc8Stdenv;
@@ -22277,7 +22277,7 @@ in
 
   wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
 
-  wrapWithEnv = callPackage ../build-support/neowrap.nix { }; # not actually a package
+  wrapGeneric = callPackage ../build-support/neowrap.nix { }; # not actually a package
 
   neovim-unwrapped = callPackage ../applications/editors/neovim {
     lua =
