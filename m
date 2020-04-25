From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wrapGAppsHook: move to a separate file
Date: Sat, 25 Apr 2020 00:15:33 +0000
Message-ID: <85976.patch.69b89979ba52@nixpkgs.nixlore.dev>
In-Reply-To: <85976@nixpkgs.nixlore.dev>
References: <85976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85976/commits/69b89979ba52709d5df17a6b728d796bd366aa2e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook.sh            | 93 -------------------
 .../setup-hooks/wrap-gapps-hook/default.nix   | 16 ++++
 .../wrap-gapps-hook/wrap-gapps-hook.sh        | 93 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 110 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
 create mode 100644 pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
deleted file mode 100644
index 1a46e075dbe7..000000000000
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
+++ /dev/null
@@ -1,93 +0,0 @@
-# shellcheck shell=bash
-gappsWrapperArgs=()
-
-find_gio_modules() {
-    if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
-        gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$1/lib/gio/modules")
-    fi
-}
-
-addEnvHooks "${targetOffset:?}" find_gio_modules
-
-gappsWrapperArgsHook() {
-    if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
-        gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
-    fi
-
-    if [ -n "$XDG_ICON_DIRS" ]; then
-        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS")
-    fi
-
-    if [ -n "$GSETTINGS_SCHEMAS_PATH" ]; then
-        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH")
-    fi
-
-    # Check for prefix as well
-    if [ -d "${prefix:?}/share" ]; then
-        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$prefix/share")
-    fi
-
-    if [ -d "$prefix/lib/gio/modules" ] && [ -n "$(ls -A "$prefix/lib/gio/modules")" ]; then
-        gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$prefix/lib/gio/modules")
-    fi
-
-    for v in ${wrapPrefixVariables:-} GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
-        if [ -n "${!v}" ]; then
-            gappsWrapperArgs+=(--prefix "$v" : "${!v}")
-        fi
-    done
-}
-
-preFixupPhases+=" gappsWrapperArgsHook"
-
-wrapGApp() {
-    local program="$1"
-    shift 1
-    wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
-}
-
-# Note: $gappsWrapperArgs still gets defined even if ${dontWrapGApps-} is set.
-wrapGAppsHook() {
-    # guard against running multiple times (e.g. due to propagation)
-    [ -z "$wrapGAppsHookHasRun" ] || return 0
-    wrapGAppsHookHasRun=1
-
-    if [[ -z "${dontWrapGApps:-}" ]]; then
-        targetDirsThatExist=()
-        targetDirsRealPath=()
-
-        # wrap binaries
-        targetDirs=("${prefix}/bin" "${prefix}/libexec")
-        for targetDir in "${targetDirs[@]}"; do
-            if [[ -d "${targetDir}" ]]; then
-                targetDirsThatExist+=("${targetDir}")
-                targetDirsRealPath+=("$(realpath "${targetDir}")/")
-                find "${targetDir}" -type f -executable -print0 |
-                    while IFS= read -r -d '' file; do
-                        echo "Wrapping program '${file}'"
-                        wrapGApp "${file}"
-                    done
-            fi
-        done
-
-        # wrap links to binaries that point outside targetDirs
-        # Note: links to binaries within targetDirs do not need
-        #       to be wrapped as the binaries have already been wrapped
-        if [[ ${#targetDirsThatExist[@]} -ne 0 ]]; then
-            find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 |
-                while IFS= read -r -d '' linkPath; do
-                    linkPathReal=$(realpath "${linkPath}")
-                    for targetPath in "${targetDirsRealPath[@]}"; do
-                        if [[ "$linkPathReal" == "$targetPath"* ]]; then
-                            echo "Not wrapping link: '$linkPath' (already wrapped)"
-                            continue 2
-                        fi
-                    done
-                    echo "Wrapping link: '$linkPath'"
-                    wrapGApp "${linkPath}"
-                done
-        fi
-    fi
-}
-
-fixupOutputHooks+=(wrapGAppsHook)
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
new file mode 100644
index 000000000000..83e4cd93c197
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -0,0 +1,16 @@
+{ stdenv
+, lib
+, makeSetupHook
+, makeWrapper
+, gtk3
+, librsvg
+, dconf
+}:
+
+makeSetupHook {
+  deps = lib.optional (!stdenv.isDarwin) dconf.lib ++ [
+    gtk3
+    librsvg
+    makeWrapper
+  ];
+} ./wrap-gapps-hook.sh
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
new file mode 100644
index 000000000000..1a46e075dbe7
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -0,0 +1,93 @@
+# shellcheck shell=bash
+gappsWrapperArgs=()
+
+find_gio_modules() {
+    if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
+        gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$1/lib/gio/modules")
+    fi
+}
+
+addEnvHooks "${targetOffset:?}" find_gio_modules
+
+gappsWrapperArgsHook() {
+    if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
+        gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
+    fi
+
+    if [ -n "$XDG_ICON_DIRS" ]; then
+        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS")
+    fi
+
+    if [ -n "$GSETTINGS_SCHEMAS_PATH" ]; then
+        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH")
+    fi
+
+    # Check for prefix as well
+    if [ -d "${prefix:?}/share" ]; then
+        gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$prefix/share")
+    fi
+
+    if [ -d "$prefix/lib/gio/modules" ] && [ -n "$(ls -A "$prefix/lib/gio/modules")" ]; then
+        gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$prefix/lib/gio/modules")
+    fi
+
+    for v in ${wrapPrefixVariables:-} GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
+        if [ -n "${!v}" ]; then
+            gappsWrapperArgs+=(--prefix "$v" : "${!v}")
+        fi
+    done
+}
+
+preFixupPhases+=" gappsWrapperArgsHook"
+
+wrapGApp() {
+    local program="$1"
+    shift 1
+    wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
+}
+
+# Note: $gappsWrapperArgs still gets defined even if ${dontWrapGApps-} is set.
+wrapGAppsHook() {
+    # guard against running multiple times (e.g. due to propagation)
+    [ -z "$wrapGAppsHookHasRun" ] || return 0
+    wrapGAppsHookHasRun=1
+
+    if [[ -z "${dontWrapGApps:-}" ]]; then
+        targetDirsThatExist=()
+        targetDirsRealPath=()
+
+        # wrap binaries
+        targetDirs=("${prefix}/bin" "${prefix}/libexec")
+        for targetDir in "${targetDirs[@]}"; do
+            if [[ -d "${targetDir}" ]]; then
+                targetDirsThatExist+=("${targetDir}")
+                targetDirsRealPath+=("$(realpath "${targetDir}")/")
+                find "${targetDir}" -type f -executable -print0 |
+                    while IFS= read -r -d '' file; do
+                        echo "Wrapping program '${file}'"
+                        wrapGApp "${file}"
+                    done
+            fi
+        done
+
+        # wrap links to binaries that point outside targetDirs
+        # Note: links to binaries within targetDirs do not need
+        #       to be wrapped as the binaries have already been wrapped
+        if [[ ${#targetDirsThatExist[@]} -ne 0 ]]; then
+            find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 |
+                while IFS= read -r -d '' linkPath; do
+                    linkPathReal=$(realpath "${linkPath}")
+                    for targetPath in "${targetDirsRealPath[@]}"; do
+                        if [[ "$linkPathReal" == "$targetPath"* ]]; then
+                            echo "Not wrapping link: '$linkPath' (already wrapped)"
+                            continue 2
+                        fi
+                    done
+                    echo "Wrapping link: '$linkPath'"
+                    wrapGApp "${linkPath}"
+                done
+        fi
+    fi
+}
+
+fixupOutputHooks+=(wrapGAppsHook)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e397bf15562..7204ec17c553 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -502,9 +502,7 @@ in
 
   findXMLCatalogs = makeSetupHook { } ../build-support/setup-hooks/find-xml-catalogs.sh;
 
-  wrapGAppsHook = makeSetupHook {
-    deps = lib.optional (!stdenv.isDarwin) dconf.lib ++ [ gtk3 librsvg makeWrapper ];
-  } ../build-support/setup-hooks/wrap-gapps-hook.sh;
+  wrapGAppsHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook { };
 
   separateDebugInfo = makeSetupHook { } ../build-support/setup-hooks/separate-debug-info.sh;
 
