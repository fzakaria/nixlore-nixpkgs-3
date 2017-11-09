From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] treewide: Rename `addToSearchPath*` to `appendToSearchPath`
Date: Thu, 09 Nov 2017 01:20:30 +0000
Message-ID: <31414.patch.1ca5f69100cb@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414/commits/1ca5f69100cb649ac1859511222a7fa854b2807a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following commit will add a way to prepend, so this makes the
choice explicit.
---
 pkgs/applications/misc/xautoclick/default.nix |  2 +-
 .../applications/science/math/R/setup-hook.sh |  2 +-
 .../bintools-wrapper/setup-hook.sh            |  6 +++---
 pkgs/build-support/cc-wrapper/setup-hook.sh   |  6 +++---
 .../gcc-wrapper-old/setup-hook.sh             |  8 ++++----
 .../setup-hooks/setup-debug-info-dirs.sh      |  2 +-
 .../build-support/setup-hooks/win-dll-link.sh |  2 +-
 .../icons/hicolor-icon-theme/setup-hook.sh    |  2 +-
 .../desktops/gnome-3/core/grilo/setup-hook.sh |  2 +-
 pkgs/desktops/gnustep/make/builder.sh         | 20 +++++++++----------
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
 pkgs/development/interpreters/php/default.nix |  2 +-
 .../interpreters/python/setup-hook.sh         |  2 +-
 pkgs/development/interpreters/python/wrap.sh  |  8 ++++----
 .../development/interpreters/ruby/default.nix |  2 +-
 pkgs/development/libraries/glib/setup-hook.sh |  4 ++--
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
 pkgs/stdenv/generic/setup.sh                  | 10 +++++-----
 pkgs/tools/admin/tigervnc/default.nix         |  2 +-
 pkgs/tools/admin/tightvnc/default.nix         |  2 +-
 .../bluetooth/obex-data-server/default.nix    |  2 +-
 47 files changed, 86 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/misc/xautoclick/default.nix b/pkgs/applications/misc/xautoclick/default.nix
index bb18da4d4ada..1bba12c34622 100644
--- a/pkgs/applications/misc/xautoclick/default.nix
+++ b/pkgs/applications/misc/xautoclick/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   preConfigure = stdenv.lib.optional qtSupport ''
     mkdir .bin
     ln -s ${qt4}/bin/moc .bin/moc-qt4
-    addToSearchPath PATH .bin
+    appendToSearchPath PATH .bin
   '';
 
   meta = {
diff --git a/pkgs/applications/science/math/R/setup-hook.sh b/pkgs/applications/science/math/R/setup-hook.sh
index 09a775db9bf5..fb82cc463833 100644
--- a/pkgs/applications/science/math/R/setup-hook.sh
+++ b/pkgs/applications/science/math/R/setup-hook.sh
@@ -1,5 +1,5 @@
 addRLibPath () {
-    addToSearchPath R_LIBS_SITE $1/library
+    appendToSearchPath R_LIBS_SITE $1/library
 }
 
 envHooks+=(addRLibPath)
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 43f79ec59200..3818d70c8cfe 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -34,17 +34,17 @@ envHooks+=(bintoolsWrapper_addLDVars)
 
 # shellcheck disable=SC2157
 if [ -n "@bintools_bin@" ]; then
-    addToSearchPath _PATH @bintools_bin@/bin
+    appendToSearchPath _PATH @bintools_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@libc_bin@" ]; then
-    addToSearchPath _PATH @libc_bin@/bin
+    appendToSearchPath _PATH @libc_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@coreutils_bin@" ]; then
-    addToSearchPath _PATH @coreutils_bin@/bin
+    appendToSearchPath _PATH @coreutils_bin@/bin
 fi
 
 # Export tool environment variables so various build systems use the right ones.
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index a922193ad2e7..3ec00d959f57 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -107,17 +107,17 @@ envHooks+=(ccWrapper_addCVars)
 
 # shellcheck disable=SC2157
 if [ -n "@cc@" ]; then
-    addToSearchPath _PATH @cc@/bin
+    appendToSearchPath _PATH @cc@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@libc_bin@" ]; then
-    addToSearchPath _PATH @libc_bin@/bin
+    appendToSearchPath _PATH @libc_bin@/bin
 fi
 
 # shellcheck disable=SC2157
 if [ -n "@coreutils_bin@" ]; then
-    addToSearchPath _PATH @coreutils_bin@/bin
+    appendToSearchPath _PATH @coreutils_bin@/bin
 fi
 
 # Export tool environment variables so various build systems use the right ones.
diff --git a/pkgs/build-support/gcc-wrapper-old/setup-hook.sh b/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
index d8bdf858ae58..63de8aa11e8c 100644
--- a/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
+++ b/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
@@ -17,17 +17,17 @@ envHooks=(${envHooks[@]} addCVars)
 # Note: these come *after* $out in the PATH (see setup.sh).
 
 if test -n "@gcc@"; then
-    addToSearchPath PATH @gcc@/bin
+    appendToSearchPath PATH @gcc@/bin
 fi
 
 if test -n "@binutils@"; then
-    addToSearchPath PATH @binutils@/bin
+    appendToSearchPath PATH @binutils@/bin
 fi
 
 if test -n "@libc@"; then
-    addToSearchPath PATH @libc_bin@/bin
+    appendToSearchPath PATH @libc_bin@/bin
 fi
 
 if test -n "@coreutils@"; then
-    addToSearchPath PATH @coreutils@/bin
+    appendToSearchPath PATH @coreutils@/bin
 fi
diff --git a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
index 2fd2a2d6da6f..e15a6160a504 100644
--- a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
+++ b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
@@ -1,5 +1,5 @@
 setupDebugInfoDirs () {
-    addToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
+    appendToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
 }
 
 envHooks+=(setupDebugInfoDirs)
diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index 6130f32bef86..6cbf4c60caba 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -16,7 +16,7 @@ _linkDLLs() {
     local DLLPATH=""
     local outName
     for outName in $outputs; do
-        addToSearchPath DLLPATH "${!outName}/bin"
+        appendToSearchPath DLLPATH "${!outName}/bin"
     done
     DLLPATH="$DLLPATH:$PATH"
 
diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
index 05ab9b3d65df..1cad3ff8a4a8 100644
--- a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
@@ -3,7 +3,7 @@ hicolorIconThemeHook() {
 
     # where to find icon themes
     if [ -d "$1/share/icons" ]; then
-      addToSearchPath XDG_ICON_DIRS $1/share
+      appendToSearchPath XDG_ICON_DIRS $1/share
     fi
 	
 }
diff --git a/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh b/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
index 3291e38addb8..273a6f05c5e2 100644
--- a/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
+++ b/pkgs/desktops/gnome-3/core/grilo/setup-hook.sh
@@ -1,6 +1,6 @@
 make_grilo_find_plugins() {
     if [ -d "$1"/lib/grilo-0.3 ]; then
-        addToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
+        appendToSearchPath GRL_PLUGIN_PATH "$1/lib/grilo-0.3"
     fi
 }
 
diff --git a/pkgs/desktops/gnustep/make/builder.sh b/pkgs/desktops/gnustep/make/builder.sh
index 1655a75eeba3..9b1c9a7b3848 100644
--- a/pkgs/desktops/gnustep/make/builder.sh
+++ b/pkgs/desktops/gnustep/make/builder.sh
@@ -30,27 +30,27 @@ postInstall() {
     # add the current package to the paths
     local tmp="$out/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
     fi
     tmp="$out/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
     fi
     tmp="$out/lib/GNUstep/WebApplications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_WEB_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
     fi
     tmp="$out/bin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
     fi
     tmp="$out/sbin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
     fi
     tmp="$out/lib/GNUstep"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARY" in *"${tmp}"*) false;; *) true;; esac; then
-    	addToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
+    	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
     fi
     tmp="$out/include"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_HEADERS" in *"${tmp}"*) false;; *) true;; esac; then
@@ -62,19 +62,19 @@ postInstall() {
     fi
     tmp="$out/lib"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARIES" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
     fi
     tmp="$out/share/GNUstep/Documentation"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
     fi
     tmp="$out/share/man"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_MAN" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
     fi
     tmp="$out/share/info"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_INFO" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
     fi
     
     # write the config file
diff --git a/pkgs/desktops/gnustep/make/setup-hook.sh b/pkgs/desktops/gnustep/make/setup-hook.sh
index 71618ef960f9..dde3b55f763d 100644
--- a/pkgs/desktops/gnustep/make/setup-hook.sh
+++ b/pkgs/desktops/gnustep/make/setup-hook.sh
@@ -27,27 +27,27 @@ addEnvVars() {
 
     local tmp="$1/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$tmp"
     fi
     tmp="$1/lib/GNUstep/Applications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$tmp"
     fi
     tmp="$1/lib/GNUstep/WebApplications"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_WEB_APPS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$tmp"
     fi
     tmp="$1/bin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$tmp"
     fi
     tmp="$1/sbin"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$tmp"
     fi
     tmp="$1/lib/GNUstep"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARY" in *"${tmp}"*) false;; *) true;; esac; then
-    	addToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
+    	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$tmp"
     fi
     tmp="$1/include"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_HEADERS" in *"${tmp}"*) false;; *) true;; esac; then
@@ -59,19 +59,19 @@ addEnvVars() {
     fi
     tmp="$1/lib"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_LIBRARIES" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$tmp"
     fi
     tmp="$1/share/GNUstep/Documentation"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$tmp"
     fi
     tmp="$1/share/man"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_MAN" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$tmp"
     fi
     tmp="$1/share/info"
     if [ -d "$tmp" ] && case "$NIX_GNUSTEP_SYSTEM_DOC_INFO" in *"${tmp}"*) false;; *) true;; esac; then
-	addToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
+	appendToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
     fi
 }
 envHooks=(${envHooks[@]} addEnvVars)
diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
index 110c06e6f8ad..4d4710728999 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -35,7 +35,7 @@ let
 
     setupHook = if setupHook == null
     then writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
     ''
     else setupHook;
 
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 9e160acf2d40..1ba64f7a1f0a 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -38,7 +38,7 @@ let
 
     setupHook = if setupHook == null
     then writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib"
     ''
     else setupHook;
 
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 224d111026af..f14f43158e4e 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -46,7 +46,7 @@ let
     inherit src;
 
     setupHook = writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     postPatch = ''
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index d0af0b59c9f9..4259bb5b6fd7 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -18,7 +18,7 @@ let
     };
 
     setupHook = writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     dontStrip = true;
diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
index 4de7e3cc01ea..eb724796acaf 100644
--- a/pkgs/development/beam-modules/webdriver/default.nix
+++ b/pkgs/development/beam-modules/webdriver/default.nix
@@ -18,7 +18,7 @@ let
     };
 
     setupHook = writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+       appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
     '';
 
     buildInputs = [ erlang ];
diff --git a/pkgs/development/compilers/chicken/setup-hook.sh b/pkgs/development/compilers/chicken/setup-hook.sh
index d7f28539dc64..c227b60a978e 100644
--- a/pkgs/development/compilers/chicken/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/setup-hook.sh
@@ -1,6 +1,6 @@
 addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
-    # addToSearchPathWithCustomDelimiter \; CHICKEN_INCLUDE_PATH "$1/share/"
+    appendToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
+    # appendToSearchPathWithCustomDelimiter \; CHICKEN_INCLUDE_PATH "$1/share/"
     export CHICKEN_INCLUDE_PATH="$1/share;$CHICKEN_INCLUDE_PATH"
 }
 
diff --git a/pkgs/development/compilers/go/setup-hook.sh b/pkgs/development/compilers/go/setup-hook.sh
index 1b91c8312b88..306926cc2ba2 100644
--- a/pkgs/development/compilers/go/setup-hook.sh
+++ b/pkgs/development/compilers/go/setup-hook.sh
@@ -1,5 +1,5 @@
 addToGoPath() {
-    addToSearchPath GOPATH $1/share/go
+    appendToSearchPath GOPATH $1/share/go
 }
 
 envHooks=(${envHooks[@]} addToGoPath)
diff --git a/pkgs/development/compilers/haxe/setup-hook.sh b/pkgs/development/compilers/haxe/setup-hook.sh
index 21cc0206859f..bcb10305efa9 100644
--- a/pkgs/development/compilers/haxe/setup-hook.sh
+++ b/pkgs/development/compilers/haxe/setup-hook.sh
@@ -1,6 +1,6 @@
 addHaxeLibPath() {
   if [ ! -d "$1/lib/haxe/std" ]; then
-    addToSearchPath HAXELIB_PATH "$1/lib/haxe"
+    appendToSearchPath HAXELIB_PATH "$1/lib/haxe"
   fi
 }
 
diff --git a/pkgs/development/interpreters/elixir/setup-hook.sh b/pkgs/development/interpreters/elixir/setup-hook.sh
index 2ed3b2e6454b..6efb1106bfcf 100644
--- a/pkgs/development/interpreters/elixir/setup-hook.sh
+++ b/pkgs/development/interpreters/elixir/setup-hook.sh
@@ -1,5 +1,5 @@
 addErlLibPath() {
-    addToSearchPath ERL_LIBS $1/lib/elixir/lib
+    appendToSearchPath ERL_LIBS $1/lib/elixir/lib
 }
 
 envHooks+=(addErlLibPath)
diff --git a/pkgs/development/interpreters/erlang/setup-hook.sh b/pkgs/development/interpreters/erlang/setup-hook.sh
index 68c0f762dfc5..98b76972ab1c 100644
--- a/pkgs/development/interpreters/erlang/setup-hook.sh
+++ b/pkgs/development/interpreters/erlang/setup-hook.sh
@@ -1,5 +1,5 @@
 addErlangLibPath() {
-    addToSearchPath ERL_LIBS $1/lib/erlang/lib
+    appendToSearchPath ERL_LIBS $1/lib/erlang/lib
 }
 
 envHooks+=(addErlangLibPath)
diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index ff192c072865..a1994c419b7c 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -33,7 +33,7 @@ jruby = stdenv.mkDerivation rec {
      mkdir -p $out/nix-support
      cat > $out/nix-support/setup-hook <<EOF
        addGemPath() {
-         addToSearchPath GEM_PATH \$1/${passthru.gemPath}
+         appendToSearchPath GEM_PATH \$1/${passthru.gemPath}
        }
 
        envHooks+=(addGemPath)
diff --git a/pkgs/development/interpreters/perl/setup-hook.sh b/pkgs/development/interpreters/perl/setup-hook.sh
index a8656b8531db..6e11db48e452 100644
--- a/pkgs/development/interpreters/perl/setup-hook.sh
+++ b/pkgs/development/interpreters/perl/setup-hook.sh
@@ -1,5 +1,5 @@
 addPerlLibPath () {
-    addToSearchPath PERL5LIB $1/lib/perl5/site_perl
+    appendToSearchPath PERL5LIB $1/lib/perl5/site_perl
 }
 
 envHooks+=(addPerlLibPath)
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index db4eb6eaee0c..a743760cda36 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -279,7 +279,7 @@ let
             --replace '@PHP_LDFLAGS@' ""
         done
 
-        #[[ -z "$libxml2" ]] || addToSearchPath PATH $libxml2/bin
+        #[[ -z "$libxml2" ]] || appendToSearchPath PATH $libxml2/bin
 
         export EXTENSION_DIR=$out/lib/php/extensions
 
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index dda9bed39f85..d7fc41616635 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -1,5 +1,5 @@
 addPythonPath() {
-    addToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
+    appendToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
 }
 
 toPythonPath() {
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index 01b573e6ad5d..75d2c6d173fc 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -17,7 +17,7 @@ buildPythonPath() {
     program_PYTHONPATH=
     program_PATH=
     pythonPathsSeen["@python@"]=1
-    addToSearchPath program_PATH @python@/bin
+    appendToSearchPath program_PATH @python@/bin
     for path in $pythonPath; do
         _addToPythonPath $path
     done
@@ -90,10 +90,10 @@ _addToPythonPath() {
     # Stop if we've already visited here.
     if [ -n "${pythonPathsSeen[$dir]}" ]; then return; fi
     pythonPathsSeen[$dir]=1
-    # addToSearchPath is defined in stdenv/generic/setup.sh. It will have
+    # appendToSearchPath is defined in stdenv/generic/setup.sh. It will have
     # the effect of calling `export program_X=$dir/...:$program_X`.
-    addToSearchPath program_PYTHONPATH $dir/lib/@libPrefix@/site-packages
-    addToSearchPath program_PATH $dir/bin
+    appendToSearchPath program_PYTHONPATH $dir/lib/@libPrefix@/site-packages
+    appendToSearchPath program_PATH $dir/bin
 
     # Inspect the propagated inputs (if they exist) and recur on them.
     local prop="$dir/nix-support/propagated-build-inputs"
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index d664c00bc31d..2f272d95c8c7 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -139,7 +139,7 @@ let
           mkdir -p $out/nix-support
           cat > $out/nix-support/setup-hook <<EOF
           addGemPath() {
-            addToSearchPath GEM_PATH \$1/${passthru.gemPath}
+            appendToSearchPath GEM_PATH \$1/${passthru.gemPath}
           }
 
           envHooks+=(addGemPath)
diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index c5cf293902cd..5c1797b9646f 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -2,7 +2,7 @@
 make_glib_find_gsettings_schemas() {
     # For packages that need gschemas of other packages (e.g. empathy)
     if [ -d "$1"/share/gsettings-schemas/*/glib-2.0/schemas ]; then
-        addToSearchPath GSETTINGS_SCHEMAS_PATH "$1/share/gsettings-schemas/"*
+        appendToSearchPath GSETTINGS_SCHEMAS_PATH "$1/share/gsettings-schemas/"*
     fi
 }
 envHooks+=(make_glib_find_gsettings_schemas)
@@ -20,7 +20,7 @@ glibPreFixupPhase() {
         mv "${!outputLib}/share/glib-2.0/schemas" "${!outputLib}/share/gsettings-schemas/$name/glib-2.0/"
     fi
 
-    addToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
+    appendToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
 }
 preFixupPhases+=(glibPreFixupPhase)
 
diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
index 583d8475ec3b..3efd48b457bb 100644
--- a/pkgs/development/libraries/gobject-introspection/setup-hook.sh
+++ b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
@@ -2,12 +2,12 @@ make_gobject_introspection_find_gir_files() {
 
     # required for .typelib files, eg mypaint git version
     if [ -d "$1/lib/girepository-1.0" ]; then
-      addToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
+      appendToSearchPath GI_TYPELIB_PATH $1/lib/girepository-1.0
     fi
 
     # XDG_DATA_DIRS: required for .gir files?
     if [ -d "$1/share" ]; then
-      addToSearchPath XDG_DATA_DIRS $1/share
+      appendToSearchPath XDG_DATA_DIRS $1/share
     fi
 }
 
diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
index c1b1e21852cf..7d946e2ce40e 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
@@ -1,6 +1,6 @@
 _ecmEnvHook() {
-    addToSearchPath XDG_DATA_DIRS "$1/share"
-    addToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
+    appendToSearchPath XDG_DATA_DIRS "$1/share"
+    appendToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
 }
 envHooks+=(_ecmEnvHook)
 
diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
index 5cfffbd622d1..5bd645ab8a97 100644
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
@@ -1,5 +1,5 @@
 addXdgData() {
-    addToSearchPath XDG_DATA_DIRS "$1/share"
+    appendToSearchPath XDG_DATA_DIRS "$1/share"
 }
 
 envHooks+=(addXdgData)
diff --git a/pkgs/development/libraries/librep/setup-hook.sh b/pkgs/development/libraries/librep/setup-hook.sh
index 420d63d6c513..be97b1767107 100644
--- a/pkgs/development/libraries/librep/setup-hook.sh
+++ b/pkgs/development/libraries/librep/setup-hook.sh
@@ -1,5 +1,5 @@
 addRepDLLoadPath () {
-    addToSearchPath REP_DL_LOAD_PATH $1/lib/rep
+    appendToSearchPath REP_DL_LOAD_PATH $1/lib/rep
 }
 
 envHooks+=(addRepDLLoadPath)
diff --git a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
index c499d370d866..3f3bc3b7aecd 100644
--- a/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
+++ b/pkgs/development/libraries/physics/lhapdf/pdfset-hook.sh
@@ -1,5 +1,5 @@
 @name@ () {
-  addToSearchPath LHAPDF_DATA_PATH "@out@"
+  appendToSearchPath LHAPDF_DATA_PATH "@out@"
 }
 
 postHooks+=(@name@)
diff --git a/pkgs/development/libraries/rep-gtk/setup-hook.sh b/pkgs/development/libraries/rep-gtk/setup-hook.sh
index 420d63d6c513..be97b1767107 100644
--- a/pkgs/development/libraries/rep-gtk/setup-hook.sh
+++ b/pkgs/development/libraries/rep-gtk/setup-hook.sh
@@ -1,5 +1,5 @@
 addRepDLLoadPath () {
-    addToSearchPath REP_DL_LOAD_PATH $1/lib/rep
+    appendToSearchPath REP_DL_LOAD_PATH $1/lib/rep
 }
 
 envHooks+=(addRepDLLoadPath)
diff --git a/pkgs/development/ocaml-modules/eliom/setup-hook.sh b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
index 096d8f8bf635..38ea739e5083 100644
--- a/pkgs/development/ocaml-modules/eliom/setup-hook.sh
+++ b/pkgs/development/ocaml-modules/eliom/setup-hook.sh
@@ -1,5 +1,5 @@
 addOcsigenDistilleryTemplate() {
-    addToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
+    appendToSearchPathWithCustomDelimiter : ELIOM_DISTILLERY_PATH $1/eliom-distillery-templates
 }
 
 envHooks+=(addOcsigenDistilleryTemplate)
diff --git a/pkgs/development/pure-modules/generic-setup-hook.sh b/pkgs/development/pure-modules/generic-setup-hook.sh
index efaa2211ae66..d236c24b25cf 100644
--- a/pkgs/development/pure-modules/generic-setup-hook.sh
+++ b/pkgs/development/pure-modules/generic-setup-hook.sh
@@ -1,2 +1,2 @@
-addToSearchPath PURE_INCLUDE $1/lib/pure
-addToSearchPath PURE_LIBRARY $1/lib/pure
+appendToSearchPath PURE_INCLUDE $1/lib/pure
+appendToSearchPath PURE_LIBRARY $1/lib/pure
diff --git a/pkgs/development/ruby-modules/gem/gem-post-build.rb b/pkgs/development/ruby-modules/gem/gem-post-build.rb
index f0322b67f61f..8a02fcab0bba 100644
--- a/pkgs/development/ruby-modules/gem/gem-post-build.rb
+++ b/pkgs/development/ruby-modules/gem/gem-post-build.rb
@@ -45,9 +45,9 @@ end
 
 # add this gem to the GEM_PATH for dependencies
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
-  f.puts("addToSearchPath GEM_PATH #{gem_home}")
+  f.puts("appendToSearchPath GEM_PATH #{gem_home}")
   spec.require_paths.each do |dir|
-    f.puts("addToSearchPath RUBYLIB #{install_path}/#{dir}")
+    f.puts("appendToSearchPath RUBYLIB #{install_path}/#{dir}")
   end
 end
 
diff --git a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
index 8eac766554e1..ed4312d9ed3a 100644
--- a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
+++ b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
@@ -152,6 +152,6 @@ end
 # make the lib available during bundler/git installs
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
   spec.require_paths.each do |dir|
-    f.puts("addToSearchPath RUBYLIB #{source.install_path}/#{dir}")
+    f.puts("appendToSearchPath RUBYLIB #{source.install_path}/#{dir}")
   end
 end
diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index 614e00314212..ab8e85c699a2 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -1,5 +1,5 @@
 addCMakeParams() {
-    addToSearchPath CMAKE_PREFIX_PATH $1
+    appendToSearchPath CMAKE_PREFIX_PATH $1
 }
 
 fixCmakeFiles() {
diff --git a/pkgs/development/tools/erlang/cuter/default.nix b/pkgs/development/tools/erlang/cuter/default.nix
index fb84bbbf1df3..1e387195f2a7 100644
--- a/pkgs/development/tools/erlang/cuter/default.nix
+++ b/pkgs/development/tools/erlang/cuter/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   setupHook = writeText "setupHook.sh" ''
-    addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
+    appendToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
   '';
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/development/tools/misc/automake/setup-hook.sh b/pkgs/development/tools/misc/automake/setup-hook.sh
index 5cd8c6229f68..100aa64da998 100644
--- a/pkgs/development/tools/misc/automake/setup-hook.sh
+++ b/pkgs/development/tools/misc/automake/setup-hook.sh
@@ -1,5 +1,5 @@
 addAclocals () {
-    addToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
+    appendToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
 }
 
 envHooks+=(addAclocals)
diff --git a/pkgs/development/tools/misc/pkgconfig/setup-hook.sh b/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
index 1c153976a343..bfc10624a735 100644
--- a/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
+++ b/pkgs/development/tools/misc/pkgconfig/setup-hook.sh
@@ -1,6 +1,6 @@
 addPkgConfigPath () {
-    addToSearchPath PKG_CONFIG_PATH $1/lib/pkgconfig
-    addToSearchPath PKG_CONFIG_PATH $1/share/pkgconfig
+    appendToSearchPath PKG_CONFIG_PATH $1/lib/pkgconfig
+    appendToSearchPath PKG_CONFIG_PATH $1/share/pkgconfig
 }
 
 if test -n "$crossConfig"; then
diff --git a/pkgs/development/web/nodejs/setup-hook.sh b/pkgs/development/web/nodejs/setup-hook.sh
index e1f4d9089f38..fe9e2fa747f1 100644
--- a/pkgs/development/web/nodejs/setup-hook.sh
+++ b/pkgs/development/web/nodejs/setup-hook.sh
@@ -1,5 +1,5 @@
 addNodePath () {
-    addToSearchPath NODE_PATH $1/lib/node_modules
+    appendToSearchPath NODE_PATH $1/lib/node_modules
 }
 
 envHooks+=(addNodePath)
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 686ed68cedeb..9e24c1f6725d 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -173,7 +173,7 @@ trap "exitHandler" EXIT
 # Helper functions.
 
 
-addToSearchPathWithCustomDelimiter() {
+appendToSearchPathWithCustomDelimiter() {
     local delimiter="$1"
     local varName="$2"
     local dir="$3"
@@ -184,8 +184,8 @@ addToSearchPathWithCustomDelimiter() {
 
 PATH_DELIMITER=':'
 
-addToSearchPath() {
-    addToSearchPathWithCustomDelimiter "${PATH_DELIMITER}" "$@"
+appendToSearchPath() {
+    appendToSearchPathWithCustomDelimiter "${PATH_DELIMITER}" "$@"
 }
 
 
@@ -270,7 +270,7 @@ shopt -s nullglob
 PATH=
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
-    addToSearchPath PATH "$i/bin"
+    appendToSearchPath PATH "$i/bin"
 done
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
@@ -348,7 +348,7 @@ activatePackage() {
     fi
 
     if [ -d "$pkg/bin" ]; then
-        addToSearchPath _PATH "$pkg/bin"
+        appendToSearchPath _PATH "$pkg/bin"
     fi
 
     if [ -f "$pkg/nix-support/setup-hook" ]; then
diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
index 5ba53c75371e..6b75689a80ab 100644
--- a/pkgs/tools/admin/tigervnc/default.nix
+++ b/pkgs/tools/admin/tigervnc/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     fontPath=
     for i in $fontDirectories; do
       for j in $(find $i -name fonts.dir); do
-        addToSearchPathWithCustomDelimiter "," fontPath $(dirname $j)
+        appendToSearchPathWithCustomDelimiter "," fontPath $(dirname $j)
       done
     done
     sed -i -e '/^\$cmd \.= " -pn";/a$cmd .= " -fp '"$fontPath"'";' unix/vncserver
diff --git a/pkgs/tools/admin/tightvnc/default.nix b/pkgs/tools/admin/tightvnc/default.nix
index 4027b3d531c3..ed38972e4919 100644
--- a/pkgs/tools/admin/tightvnc/default.nix
+++ b/pkgs/tools/admin/tightvnc/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     fontPath=
     for i in $fontDirectories; do
       for j in $(find $i -name fonts.dir); do
-        addToSearchPathWithCustomDelimiter "," fontPath $(dirname $j)
+        appendToSearchPathWithCustomDelimiter "," fontPath $(dirname $j)
       done
     done
 
diff --git a/pkgs/tools/bluetooth/obex-data-server/default.nix b/pkgs/tools/bluetooth/obex-data-server/default.nix
index 53a193749d3c..85d19e44430d 100644
--- a/pkgs/tools/bluetooth/obex-data-server/default.nix
+++ b/pkgs/tools/bluetooth/obex-data-server/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   patches = [ ./obex-data-server-0.4.6-build-fixes-1.patch ];
 
   preConfigure = ''
-  addToSearchPath PKG_CONFIG_PATH ${openobex}/lib64/pkgconfig
+  appendToSearchPath PKG_CONFIG_PATH ${openobex}/lib64/pkgconfig
   export PKG_CONFIG_PATH="${dbus_libs.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"
   '';
 
