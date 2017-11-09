From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] treewide: Use `prependToSearchPath*` instead of `appendToSearchPath*` in env hooks
Date: Thu, 09 Nov 2017 01:20:34 +0000
Message-ID: <31414.patch.9fc8ec47175b@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414/commits/9fc8ec47175bc339763adf4c8dd394494334d948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the packages are accumulated with respect to dependency order,
later packages should supercede older packages.
---
 .../applications/science/math/R/setup-hook.sh |  2 +-
 .../setup-hooks/setup-debug-info-dirs.sh      |  2 +-
 .../build-support/setup-hooks/win-dll-link.sh |  2 +-
 .../icons/hicolor-icon-theme/setup-hook.sh    |  2 +-
 .../desktops/gnome-3/core/grilo/setup-hook.sh |  2 +-
 pkgs/desktops/gnustep/make/setup-hook.sh      | 20 +++++++++----------
 .../beam-modules/build-erlang-mk.nix          |  2 +-
 pkgs/development/beam-modules/build-mix.nix   |  2 +-
 .../development/beam-modules/build-rebar3.nix |  2 +-
 pkgs/development/beam-modules/hex/default.nix |  2 +-
 .../beam-modules/webdriver/default.nix        |  2 +-
 .../compilers/chicken/setup-hook.sh           |  4 ++--
 pkgs/development/compilers/go/setup-hook.sh   |  2 +-
 pkgs/development/compilers/haxe/setup-hook.sh |  2 +-
 .../interpreters/elixir/setup-hook.sh         |  2 +-
 .../interpreters/erlang/setup-hook.sh         |  2 +-
 .../interpreters/jruby/default.nix            |  2 +-
 .../interpreters/perl/setup-hook.sh           |  2 +-
 .../interpreters/python/setup-hook.sh         |  2 +-
 .../development/interpreters/ruby/default.nix |  2 +-
 pkgs/development/libraries/glib/setup-hook.sh |  2 +-
 .../gobject-introspection/setup-hook.sh       |  4 ++--
 .../extra-cmake-modules/setup-hook.sh         |  4 ++--
 .../kde-frameworks/kdoctools/setup-hook.sh    |  2 +-
 .../libraries/librep/setup-hook.sh            |  2 +-
 .../libraries/physics/lhapdf/pdfset-hook.sh   |  2 +-
 .../libraries/rep-gtk/setup-hook.sh           |  2 +-
 .../ocaml-modules/eliom/setup-hook.sh         |  2 +-
 .../pure-modules/generic-setup-hook.sh        |  4 ++--
 .../ruby-modules/gem/gem-post-build.rb        |  4 ++--
 .../ruby-modules/gem/nix-bundle-install.rb    |  2 +-
 .../tools/build-managers/cmake/setup-hook.sh  |  2 +-
 .../tools/erlang/cuter/default.nix            |  2 +-
 .../tools/misc/automake/setup-hook.sh         |  2 +-
 .../tools/misc/pkgconfig/setup-hook.sh        |  4 ++--
 pkgs/development/web/nodejs/setup-hook.sh     |  2 +-
 36 files changed, 51 insertions(+), 51 deletions(-)
 mode change 100755 => 100644 pkgs/development/tools/build-managers/cmake/setup-hook.sh

diff --git a/pkgs/applications/science/math/R/setup-hook.sh b/pkgs/applications/science/math/R/setup-hook.sh
index fb82cc463833..ce3603e74834 100644
--- a/pkgs/applications/science/math/R/setup-hook.sh
+++ b/pkgs/applications/science/math/R/setup-hook.sh
@@ -1,5 +1,5 @@
 addRLibPath () {
-    appendToSearchPath R_LIBS_SITE $1/library
+    prependToSearchPath R_LIBS_SITE $1/library
 }
 
 envHooks+=(addRLibPath)
diff --git a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
index e15a6160a504..9d140562f441 100644
--- a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
+++ b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
@@ -1,5 +1,5 @@
 setupDebugInfoDirs () {
-    appendToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
+    prependToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
 }
 
 envHooks+=(setupDebugInfoDirs)
diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index 6cbf4c60caba..f41009ffcd30 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -16,7 +16,7 @@ _linkDLLs() {
     local DLLPATH=""
     local outName
     for outName in $outputs; do
-        appendToSearchPath DLLPATH "${!outName}/bin"
+        prependToSearchPath DLLPATH "${!outName}/bin"
     done
     DLLPATH="$DLLPATH:$PATH"
 
diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
index 1cad3ff8a4a8..efac77e54125 100644
--- a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
@@ -3,7 +3,7 @@ hicolorIconThemeHook() {
 
     # where to find icon themes
     if [ -d "$1/share/icons" ]; then
-      appendToSearchPath XDG_ICON_DIRS $1/share
+      prependToSearchPath XDG_ICON_DIRS $1/share
     fi
 	
 }
diff --git a/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh b/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
index 273a6f05c5e2..150ee22ee3f8 100644
--- a/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
+++ b/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
@@ -1,6 +1,6 @@
 make_grilo_find_plugins() {
     if [ -d "$1"/lib/grilo-0.3 ]; then
-        appendToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
+        prependToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
     fi
 }
 
diff --git a/pkgs/desktops/gnustep/make/setup-hook.sh b/pkgs/desktops/gnustep/make/setup-hook.sh
index dde3b55f763d..e60f838b4a5f 100644
--- a/pkgs/desktops/gnustep/make/setup-hook.sh
+++ b/pkgs/desktops/gnustep/make/setup-hook.sh
@@ -27,27 +27,27 @@ addEnvVars() {
 
     local tmp="$1/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
     fi
     tmp="$1/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
     fi
     tmp="$1/lib/GNUstep/WebApplications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_WEB_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
     fi
     tmp="$1/bin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
     fi
     tmp="$1/sbin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
     fi
     tmp="$1/lib/GNUstep"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARY" in *"${tmp}"*) false;; *) true;; esac; then
-    	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
+    	prependToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
     fi
     tmp="$1/include"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_HEADERS" in *"${tmp}"*) false;; *) true;; esac; then
@@ -59,19 +59,19 @@ addEnvVars() {
     fi
     tmp="$1/lib"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARIES" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
     fi
     tmp="$1/share/GNUstep/Documentation"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
     fi
     tmp="$1/share/man"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_MAN" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
     fi
     tmp="$1/share/info"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_INFO" in *"${tmp}"*) false;; *) true;; esac; then
-	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
+	prependToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
     fi
 }
 envHooks=(${envHooks[@]} addEnvVars)
diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
index 4d4710728999..42cae3015d01 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -35,7 +35,7 @@ let
 
     setupHook = if setupHook == null
     then writeText "setupHook.sh" ''
-       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+       prependToSearchPath ERL_LIBS "$1/lib/erlang/lib"
     ''
     else setupHook;
 
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 1ba64f7a1f0a..309a3d2df039 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -38,7 +38,7 @@ let
 
     setupHook = if setupHook == null
     then writeText "setupHook.sh" ''
-       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+       prependToSearchPath ERL_LIBS "$1/lib/erlang/lib"
     ''
     else setupHook;
 
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index f14f43158e4e..8c990c95acd4 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -46,7 +46,7 @@ let
     inherit src;
 
     setupHook = writeText "setupHook.sh" ''
-       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       prependToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     postPatch = ''
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 4259bb5b6fd7..7e7a112c0bbe 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -18,7 +18,7 @@ let
     };
 
     setupHook = writeText "setupHook.sh" ''
-       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       prependToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     dontStrip = true;
diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
index eb724796acaf..a2b921ea6163 100644
--- a/pkgs/development/beam-modules/webdriver/default.nix
+++ b/pkgs/development/beam-modules/webdriver/default.nix
@@ -18,7 +18,7 @@ let
     };
 
     setupHook = writeText "setupHook.sh" ''
-       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       prependToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     buildInputs = [ erlang ];
diff --git a/pkgs/development/compilers/chicken/setup-hook.sh b/pkgs/development/compilers/chicken/setup-hook.sh
index c227b60a978e..75c6e51e718a 100644
--- a/pkgs/development/compilers/chicken/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/setup-hook.sh
@@ -1,6 +1,6 @@
 addChickenRepositoryPath() {
-    appendToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
-    # appendToSearchPathWithCustomDelimiter \; CHICKEN_INCLUDE_PATH "$1/share/"
+    prependToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
+    # prependToSearchPathWithCustomDelimiter \; CHICKEN_INCLUDE_PATH "$1/share/"
     export CHICKEN_INCLUDE_PATH="$1/share;$CHICKEN_INCLUDE_PATH"
 }
 
diff --git a/pkgs/development/compilers/go/setup-hook.sh b/pkgs/development/compilers/go/setup-hook.sh
index 306926cc2ba2..67da221d799f 100644
--- a/pkgs/development/compilers/go/setup-hook.sh
+++ b/pkgs/development/compilers/go/setup-hook.sh
@@ -1,5 +1,5 @@
 addToGoPath() {
-    appendToSearchPath GOPATH $1/share/go
+    prependToSearchPath GOPATH $1/share/go
 }
 
 envHooks=(${envHooks[@]} addToGoPath)
diff --git a/pkgs/development/compilers/haxe/setup-hook.sh b/pkgs/development/compilers/haxe/setup-hook.sh
index bcb10305efa9..20dba17f3660 100644
--- a/pkgs/development/compilers/haxe/setup-hook.sh
+++ b/pkgs/development/compilers/haxe/setup-hook.sh
@@ -1,6 +1,6 @@
 addHaxeLibPath() {
   if [ ! -d "$1/lib/haxe/std" ]; then
-    appendToSearchPath HAXELIB_PATH "$1/lib/haxe"
+    prependToSearchPath HAXELIB_PATH "$1/lib/haxe"
   fi
 }
 
diff --git a/pkgs/development/interpreters/elixir/setup-hook.sh b/pkgs/development/interpreters/elixir/setup-hook.sh
index 6efb1106bfcf..398fb2ca90e0 100644
--- a/pkgs/development/interpreters/elixir/setup-hook.sh
+++ b/pkgs/development/interpreters/elixir/setup-hook.sh
@@ -1,5 +1,5 @@
 addErlLibPath() {
-    appendToSearchPath ERL_LIBS $1/lib/elixir/lib
+    prependToSearchPath ERL_LIBS $1/lib/elixir/lib
 }
 
 envHooks+=(addErlLibPath)
diff --git a/pkgs/development/interpreters/erlang/setup-hook.sh b/pkgs/development/interpreters/erlang/setup-hook.sh
index 98b76972ab1c..17dfad440212 100644
--- a/pkgs/development/interpreters/erlang/setup-hook.sh
+++ b/pkgs/development/interpreters/erlang/setup-hook.sh
@@ -1,5 +1,5 @@
 addErlangLibPath() {
-    appendToSearchPath ERL_LIBS $1/lib/erlang/lib
+    prependToSearchPath ERL_LIBS $1/lib/erlang/lib
 }
 
 envHooks+=(addErlangLibPath)
diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index a1994c419b7c..8c8c9592d5e6 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -33,7 +33,7 @@ jruby = stdenv.mkDerivation rec {
      mkdir -p $out/nix-support
      cat > $out/nix-support/setup-hook <<EOF
        addGemPath() {
-         appendToSearchPath GEM_PATH \$1/${passthru.gemPath}
+         prependToSearchPath GEM_PATH \$1/${passthru.gemPath}
        }
 
        envHooks+=(addGemPath)
diff --git a/pkgs/development/interpreters/perl/setup-hook.sh b/pkgs/development/interpreters/perl/setup-hook.sh
index 6e11db48e452..da9635460a21 100644
--- a/pkgs/development/interpreters/perl/setup-hook.sh
+++ b/pkgs/development/interpreters/perl/setup-hook.sh
@@ -1,5 +1,5 @@
 addPerlLibPath () {
-    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl
+    prependToSearchPath PERL5LIB $1/lib/perl5/site_perl
 }
 
 envHooks+=(addPerlLibPath)
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index d7fc41616635..343e5773d2e7 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -1,5 +1,5 @@
 addPythonPath() {
-    appendToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
+    prependToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
 }
 
 toPythonPath() {
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 2f272d95c8c7..e480d001c099 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -139,7 +139,7 @@ let
           mkdir -p $out/nix-support
           cat > $out/nix-support/setup-hook <<EOF
           addGemPath() {
-            appendToSearchPath GEM_PATH \$1/${passthru.gemPath}
+            prependToSearchPath GEM_PATH \$1/${passthru.gemPath}
           }
 
           envHooks+=(addGemPath)
diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index 5c1797b9646f..c5778fa2aae3 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -2,7 +2,7 @@
 make_glib_find_gsettings_schemas() {
     # For packages that need gschemas of other packages (e.g. empathy)
     if [ -d "$1"/share/gsettings-schemas/*/glib-2.0/schemas ]; then
-        appendToSearchPath GSETTINGS_SCHEMAS_PATH "$1/share/gsettings-schemas/"*
+        prependToSearchPath GSETTINGS_SCHEMAS_PATH "$1/share/gsettings-schemas/"*
     fi
 }
 envHooks+=(make_glib_find_gsettings_schemas)
diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
index 3efd48b457bb..6713a249bfea 100644
--- a/pkgs/development/libraries/gobject-introspection/setup-hook.sh
+++ b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
@@ -2,12 +2,12 @@ make_gobject_introspection_find_gir_files() {
 
     # required for .typelib files, eg mypaint git version
     if [ -d "$1/lib/girepository-1.0" ]; then
-      appendToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
+      prependToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
     fi
 
     # XDG_DATA_DIRS: required for .gir files?
     if [ -d "$1/share" ]; then
-      appendToSearchPath XDG_DATA_DIRS $1/share
+      prependToSearchPath XDG_DATA_DIRS $1/share
     fi
 }
 
diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
index 7d946e2ce40e..f131b11e7d03 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
@@ -1,6 +1,6 @@
 _ecmEnvHook() {
-    appendToSearchPath XDG_DATA_DIRS "$1/share"
-    appendToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
+    prependToSearchPath XDG_DATA_DIRS "$1/share"
+    prependToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
 }
 envHooks+=(_ecmEnvHook)
 
diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
index 5bd645ab8a97..2aaf2373a53d 100644
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
@@ -1,5 +1,5 @@
 addXdgData() {
-    appendToSearchPath XDG_DATA_DIRS "$1/share"
+    prependToSearchPath XDG_DATA_DIRS "$1/share"
 }
 
 envHooks+=(addXdgData)
diff --git a/pkgs/development/libraries/librep/setup-hook.sh b/pkgs/development/libraries/librep/setup-hook.sh
index be97b1767107..20222815db5a 100644
--- a/pkgs/development/libraries/librep/setup-hook.sh
+++ b/pkgs/development/libraries/librep/setup-hook.sh
@@ -1,5 +1,5 @@
 addRepDLLoadPath () {
-    appendToSearchPath REP_DL_LOAD_PATH $1/lib/rep
+    prependToSearchPath REP_DL_LOAD_PATH $1/lib/rep
 }
 
 envHooks+=(addRepDLLoadPath)
diff --git a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
index 3f3bc3b7aecd..61a6bcd198d1 100644
--- a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
+++ b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
@@ -1,5 +1,5 @@
 @name@ () {
-  appendToSearchPath LHAPDF_DATA_PATH "@out@"
+  prependToSearchPath LHAPDF_DATA_PATH "@out@"
 }
 
 postHooks+=(@name@)
diff --git a/pkgs/development/libraries/rep-gtk/setup-hook.sh b/pkgs/development/libraries/rep-gtk/setup-hook.sh
index be97b1767107..20222815db5a 100644
--- a/pkgs/development/libraries/rep-gtk/setup-hook.sh
+++ b/pkgs/development/libraries/rep-gtk/setup-hook.sh
@@ -1,5 +1,5 @@
 addRepDLLoadPath () {
-    appendToSearchPath REP_DL_LOAD_PATH $1/lib/rep
+    prependToSearchPath REP_DL_LOAD_PATH $1/lib/rep
 }
 
 envHooks+=(addRepDLLoadPath)
diff --git a/pkgs/development/ocaml-modules/eliom/setup-hook.sh b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
index 38ea739e5083..73de1f9a3488 100644
--- a/pkgs/development/ocaml-modules/eliom/setup-hook.sh
+++ b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
@@ -1,5 +1,5 @@
 addOcsigenDistilleryTemplate() {
-    appendToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
+    prependToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
 }
 
 envHooks+=(addOcsigenDistilleryTemplate)
diff --git a/pkgs/development/pure-modules/generic-setup-hook.sh b/pkgs/development/pure-modules/generic-setup-hook.sh
index d236c24b25cf..c15962a65b0d 100644
--- a/pkgs/development/pure-modules/generic-setup-hook.sh
+++ b/pkgs/development/pure-modules/generic-setup-hook.sh
@@ -1,2 +1,2 @@
-appendToSearchPath PURE_INCLUDE $1/lib/pure
-appendToSearchPath PURE_LIBRARY $1/lib/pure
+prependToSearchPath PURE_INCLUDE $1/lib/pure
+prependToSearchPath PURE_LIBRARY $1/lib/pure
diff --git a/pkgs/development/ruby-modules/gem/gem-post-build.rb b/pkgs/development/ruby-modules/gem/gem-post-build.rb
index 8a02fcab0bba..d2143e112b02 100644
--- a/pkgs/development/ruby-modules/gem/gem-post-build.rb
+++ b/pkgs/development/ruby-modules/gem/gem-post-build.rb
@@ -45,9 +45,9 @@ end
 
 # add this gem to the GEM_PATH for dependencies
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
-  f.puts("appendToSearchPath GEM_PATH #{gem_home}")
+  f.puts("prependToSearchPath GEM_PATH #{gem_home}")
   spec.require_paths.each do |dir|
-    f.puts("appendToSearchPath RUBYLIB #{install_path}/#{dir}")
+    f.puts("prependToSearchPath RUBYLIB #{install_path}/#{dir}")
   end
 end
 
diff --git a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
index ed4312d9ed3a..d7095112a928 100644
--- a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
+++ b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
@@ -152,6 +152,6 @@ end
 # make the lib available during bundler/git installs
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
   spec.require_paths.each do |dir|
-    f.puts("appendToSearchPath RUBYLIB #{source.install_path}/#{dir}")
+    f.puts("prependToSearchPath RUBYLIB #{source.install_path}/#{dir}")
   end
 end
diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
old mode 100755
new mode 100644
index ab8e85c699a2..3a66e14278a9
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -1,5 +1,5 @@
 addCMakeParams() {
-    appendToSearchPath CMAKE_PREFIX_PATH $1
+    prependToSearchPath CMAKE_PREFIX_PATH $1
 }
 
 fixCmakeFiles() {
diff --git a/pkgs/development/tools/erlang/cuter/default.nix b/pkgs/development/tools/erlang/cuter/default.nix
index 1e387195f2a7..417c7d68947a 100644
--- a/pkgs/development/tools/erlang/cuter/default.nix
+++ b/pkgs/development/tools/erlang/cuter/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   setupHook = writeText "setupHook.sh" ''
-    appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+    prependToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
   '';
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/development/tools/misc/automake/setup-hook.sh b/pkgs/development/tools/misc/automake/setup-hook.sh
index 100aa64da998..3688cad73fa1 100644
--- a/pkgs/development/tools/misc/automake/setup-hook.sh
+++ b/pkgs/development/tools/misc/automake/setup-hook.sh
@@ -1,5 +1,5 @@
 addAclocals () {
-    appendToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
+    prependToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
 }
 
 envHooks+=(addAclocals)
diff --git a/pkgs/development/tools/misc/pkgconfig/setup-hook.sh b/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
index bfc10624a735..1fdaf78374a1 100644
--- a/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
+++ b/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
@@ -1,6 +1,6 @@
 addPkgConfigPath () {
-    appendToSearchPath PKG_CONFIG_PATH $1/lib/pkgconfig
-    appendToSearchPath PKG_CONFIG_PATH $1/share/pkgconfig
+    prependToSearchPath PKG_CONFIG_PATH $1/lib/pkgconfig
+    prependToSearchPath PKG_CONFIG_PATH $1/share/pkgconfig
 }
 
 if test -n "$crossConfig"; then
diff --git a/pkgs/development/web/nodejs/setup-hook.sh b/pkgs/development/web/nodejs/setup-hook.sh
index fe9e2fa747f1..7f07ac657ea1 100644
--- a/pkgs/development/web/nodejs/setup-hook.sh
+++ b/pkgs/development/web/nodejs/setup-hook.sh
@@ -1,5 +1,5 @@
 addNodePath () {
-    appendToSearchPath NODE_PATH $1/lib/node_modules
+    prependToSearchPath NODE_PATH $1/lib/node_modules
 }
 
 envHooks+=(addNodePath)
