From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] gtk: split hooks so gtk2 can use hicolor hook
Date: Sun, 29 Sep 2019 23:57:42 +0000
Message-ID: <70039.patch.b3995d40beea@nixpkgs.nixlore.dev>
In-Reply-To: <70039@nixpkgs.nixlore.dev>
References: <70039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70039/commits/b3995d40beead4f82064750f002c63a1184ab82b
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/2.x.nix        |  7 +++--
 pkgs/development/libraries/gtk/3.x.nix        |  7 +++--
 .../libraries/gtk/drop-icon-theme-cache.sh    | 19 ++++++++++++
 .../gtk/gtk2-clean-immodules-cache.sh         | 12 ++++++++
 .../gtk/gtk3-clean-immodules-cache.sh         | 11 +++++++
 .../libraries/gtk/gtk3-setup-hook.sh          | 29 -------------------
 pkgs/development/libraries/gtk/setup-hook.sh  | 10 -------
 7 files changed, 52 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
 delete mode 100644 pkgs/development/libraries/gtk/gtk3-setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gtk/setup-hook.sh

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index f1a53390467a..8bef9d92f5fa 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -25,9 +25,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  setupHook = ./setup-hook.sh;
+  setupHooks =  [
+    ./gtk2-clean-immodules-cache.sh
+    ./drop-icon-theme-cache.sh
+  ];
 
-  nativeBuildInputs = [ setupHook perl pkgconfig gettext gobject-introspection ];
+  nativeBuildInputs = [ setupHooks perl pkgconfig gettext gobject-introspection ];
 
   patches = [
     ./2.0-immodules.cache.patch
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 069007179ac1..49e562ef80bc 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -49,7 +49,10 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
   outputBin = "dev";
 
-  setupHook = ./gtk3-setup-hook.sh;
+  setupHooks = [
+    ./gtk3-clean-immodules-cache.sh
+    ./drop-icon-theme-cache.sh
+  ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk+/${stdenv.lib.versions.majorMinor version}/gtk+-${version}.tar.xz";
@@ -108,7 +111,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     python3
     sassc
-    setupHook
+    setupHooks
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh b/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
new file mode 100644
index 000000000000..8f2cb8a334ae
--- /dev/null
+++ b/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
@@ -0,0 +1,19 @@
+# shellcheck shell=bash
+
+# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
+# However, since each package is installed to its own prefix, the files will only collide.
+dropIconThemeCache() {
+    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
+        local icondir="${out:?}/share/icons"
+        if [[ -d "${icondir}" ]]; then
+            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
+            find "${icondir}" -name 'icon-theme.cache' -print0 \
+              | while IFS= read -r -d '' file; do
+                echo "Removing ${file}"
+                rm -f "${file}"
+            done
+        fi
+    fi
+}
+
+preFixupPhases="$preFixupPhases dropIconThemeCache"
diff --git a/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
new file mode 100644
index 000000000000..dde991fd27cd
--- /dev/null
+++ b/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
@@ -0,0 +1,12 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtk2CleanComments)
+
+# Clean comments that link to generator of the file
+_gtk2CleanComments() {
+    local f="${prefix:?}/lib/gtk-2.0/2.10.0/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
+
diff --git a/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
new file mode 100644
index 000000000000..d2d5287831a0
--- /dev/null
+++ b/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
@@ -0,0 +1,11 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtk3CleanComments)
+
+# Clean comments that link to generator of the file
+_gtk3CleanComments() {
+    local f="${prefix:?}/lib/gtk-3.0/3.0.0/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
diff --git a/pkgs/development/libraries/gtk/gtk3-setup-hook.sh b/pkgs/development/libraries/gtk/gtk3-setup-hook.sh
deleted file mode 100644
index 5a0eea0fc285..000000000000
--- a/pkgs/development/libraries/gtk/gtk3-setup-hook.sh
+++ /dev/null
@@ -1,29 +0,0 @@
-# shellcheck shell=bash
-
-fixupOutputHooks+=(_gtk3CleanComments)
-
-# Clean comments that link to generator of the file
-_gtk3CleanComments() {
-    local f="${prefix:?}/lib/gtk-3.0/3.0.0/immodules.cache"
-    if [ -f "$f" ]; then
-        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
-    fi
-}
-
-# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
-# However, since each package is installed to its own prefix, the files will only collide.
-dropIconThemeCache() {
-    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
-        local icondir="${out:?}/share/icons"
-        if [[ -d "${icondir}" ]]; then
-            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
-            find "${icondir}" -name 'icon-theme.cache' -print0 \
-              | while IFS= read -r -d '' file; do
-                echo "Removing ${file}"
-                rm -f "${file}"
-            done
-        fi
-    fi
-}
-
-preFixupPhases="$preFixupPhases dropIconThemeCache"
diff --git a/pkgs/development/libraries/gtk/setup-hook.sh b/pkgs/development/libraries/gtk/setup-hook.sh
deleted file mode 100644
index c2b0ab502db7..000000000000
--- a/pkgs/development/libraries/gtk/setup-hook.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-fixupOutputHooks+=(_gtk2CleanComments)
-
-# Clean comments that link to generator of the file
-_gtk2CleanComments() {
-    local f="$prefix/lib/gtk-2.0/2.10.0/immodules.cache"
-    if [ -f "$f" ]; then
-        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
-    fi
-}
-
