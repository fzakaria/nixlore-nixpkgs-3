From: "William Giokas" <1007380@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: Change python3 ver setting, add nogui version
Date: Tue, 28 Apr 2015 20:17:30 +0000
Message-ID: <7619.patch.283a76126447@nixpkgs.nixlore.dev>
In-Reply-To: <7619@nixpkgs.nixlore.dev>
References: <7619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7619/commits/283a76126447855e6937edebd07b8edf1d9d9907
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of having a specific python3 configuration option, we now just
check the args.python variable passed. This can be trivially set using
stdenv.lib.overrideDerivation.

The nogui part required a bit more changes, completely removing all of
the package requirements in the configurable.nix package, splitting it
all out to the definition in all-packages.nix.

There is a new variable, args.X11, that specifies the build inputs for
building Vim with support for X. On systems where X may not be
available, using the nogui version will set args.X11 to an emply list,
causing none of the X dependencies to be built for Vim. The gui option
is set to "no" in the nogui option, but can be manually overriden with
the overrideDerivation, though then "X11" will have to also be manually
set.

There are also facilities to specify your own configure flags and inputs
if desired using the extraFlags and extraInputs arrays. This could let
users enable and disable features as they see fit through overrides and
use platform specific configure flags without adding a maintenance
burden on nixpkgs.
---
 .../applications/editors/vim/configurable.nix | 43 +++++++++++--------
 pkgs/top-level/all-packages.nix               | 27 +++++++++++-
 2 files changed, 50 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index e6c2cacc49ad..39d3d3089d9a 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -1,6 +1,7 @@
 # TODO tidy up eg The patchelf code is patching gvim even if you don't build it..
 # but I have gvim with python support now :) - Marc
-args@{pkgs, source ? "default", ...}: with args;
+args@{pkgs, source ? "default",
+extraFlags ? [], extraInputs ? [], ...}: with args;
 
 
 let inherit (args.composableDerivation) composableDerivation edf;
@@ -29,6 +30,11 @@ let inherit (args.composableDerivation) composableDerivation edf;
       source /etc/vim/vimrc
     endif
   '';
+  pythonVersion =
+    if (builtins.compareVersions args.python.version "3") > -1 then
+      { enable = "3"; disable = ""; }
+    else
+      { enable = ""; disable = "3"; };
 in
 composableDerivation {
 } (fix: {
@@ -62,15 +68,17 @@ composableDerivation {
     # if darwin support is enabled, we want to make sure we're not building with
     # OS-installed python framework
     patches = stdenv.lib.optionals
-      (stdenv.isDarwin && (config.vim.darwin or true))
+      (stdenv.isDarwin && (config.vim.darwin or true) && pythonVersion.disable == "3")
       [ ./python_framework.patch ];
 
     configureFlags
-      = [ "--enable-gui=${args.gui}" "--with-features=${args.features}" ];
+      = [ "--with-features=${args.features}"
+          "--enable-gui=${args.gui}" ]
+        ++ extraFlags;
 
     nativeBuildInputs
-      = [ ncurses pkgconfig gtk libX11 libXext libSM libXpm libXt libXaw libXau
-          libXmu glib libICE ];
+      = [ ncurses pkgconfig ]
+        ++ extraInputs;
 
     # most interpreters aren't tested yet.. (see python for example how to do it)
     flags = {
@@ -91,27 +99,24 @@ composableDerivation {
       // edf { name = "perl"; feat = "perlinterp"; enable = { nativeBuildInputs = [perl]; };} #Include Perl interpreter.
 
       // edf {
-        name = "python";
-        feat = "pythoninterp";
+        name = "gui";
         enable = {
-          nativeBuildInputs = [ python ];
-        } // lib.optionalAttrs stdenv.isDarwin {
-          configureFlags
-            = [ "--enable-pythoninterp=yes"
-                "--with-python-config-dir=${python}/lib" ];
+          nativeBuildInputs = args.X11;
+          configureFlags = [];
         };
+        disable = { configureFlags = []; };
       }
 
       // edf {
-        name = "python3";
-        feat = "python3interp";
+        name = "python";
+        feat = "python${pythonVersion.enable}interp";
         enable = {
-          nativeBuildInputs = [ pkgs.python3 ];
+          nativeBuildInputs = [ args.python ];
         } // lib.optionalAttrs stdenv.isDarwin {
           configureFlags
-            = [ "--enable-python3interp=yes"
-                "--with-python3-config-dir=${pkgs.python3}/lib"
-                "--disable-pythoninterp" ];
+            = [ "--enable-python${pythonVersion.enable}interp=yes"
+                "--with-python${pythonVersion.enable}-config-dir=${args.python}/lib"
+                "--disable-python${pythonVersion.disable}interp" ];
         };
       }
 
@@ -144,12 +149,12 @@ composableDerivation {
   cfg = {
     luaSupport       = config.vim.lua or true;
     pythonSupport    = config.vim.python or true;
-    python3Support   = config.vim.python3 or false;
     rubySupport      = config.vim.ruby or true;
     nlsSupport       = config.vim.nls or false;
     tclSupport       = config.vim.tcl or false;
     multibyteSupport = config.vim.multibyte or false;
     cscopeSupport    = config.vim.cscope or true;
+    guiSupport       = config.vim.gui or true;
     netbeansSupport  = config.netbeans or true; # eg envim is using it
 
     # by default, compile with darwin support if we're compiling on darwin, but
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bdf26fea90d..3005744a4052 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12271,18 +12271,43 @@ let
 
   vim_configurable = vimUtils.makeCustomizable (callPackage ../applications/editors/vim/configurable.nix {
     inherit (pkgs) fetchurl fetchhg stdenv ncurses pkgconfig gettext
-      composableDerivation lib config glib gtk python perl tcl ruby;
+      composableDerivation lib config glib gtk perl tcl ruby;
     inherit (pkgs.xlibs) libX11 libXext libSM libXpm libXt libXaw libXau libXmu
       libICE;
 
     features = "huge"; # one of  tiny, small, normal, big or huge
     lua = pkgs.lua5_1;
+    python = pkgs.python;
     gui = config.vim.gui or "auto";
+    X11 = [ gtk
+            pkgs.xlibs.libX11
+            pkgs.xlibs.libXext
+            pkgs.xlibs.libSM
+            pkgs.xlibs.libXpm
+            pkgs.xlibs.libXt
+            pkgs.xlibs.libXaw
+            pkgs.xlibs.libXau
+            pkgs.xlibs.libXmu
+            pkgs.xlibs.libICE ];
 
     # optional features by flags
     flags = [ "python" "X11" ]; # only flag "X11" by now
   });
 
+  vim_configurable_nogui = vimUtils.makeCustomizable (callPackage ../applications/editors/vim/configurable.nix {
+    inherit (pkgs) fetchurl fetchhg stdenv ncurses pkgconfig gettext
+      composableDerivation lib config glib perl tcl ruby;
+
+    features = "huge"; # one of  tiny, small, normal, big or huge
+    lua = pkgs.lua5_1;
+    python = pkgs.python;
+    gui = "no";
+    X11 = [];
+
+    # optional features by flags
+    flags = [ "python" ];
+  });
+
   vimNox = lowPrio (vim_configurable.override { source = "vim-nox"; });
 
   qpdfview = callPackage ../applications/misc/qpdfview {};
