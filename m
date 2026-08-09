From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] qt6.qtbase: build its setup hook with replaceVars
Date: Sun, 09 Aug 2026 12:12:26 +0000
Message-ID: <550761.patch.7e99aad2b159@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/7e99aad2b15993e0660409e23e905bcea04f0afb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh |  8 ++--
 .../libraries/qt-6/modules/qtbase/default.nix | 38 +++++++------------
 2 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index dfe89fe83a1e..48bab63f5466 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -1,13 +1,13 @@
 if [[ -n "${__nix_qtbase-}" ]]; then
     # Throw an error if a different version of Qt was already set up.
-    if [[ "$__nix_qtbase" != "@qtbaseOut@" ]]; then
+    if [[ "$__nix_qtbase" != "@out@" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
-        echo >&2 "    @qtbaseOut@"
+        echo >&2 "    @out@"
         echo >&2 "    $__nix_qtbase"
         exit 1
     fi
 else # Only set up Qt once.
-    __nix_qtbase="@qtbaseOut@"
+    __nix_qtbase="@out@"
 
     qtPluginPrefix=@qtPluginPrefix@
     qtQmlPrefix=@qtQmlPrefix@
@@ -16,7 +16,7 @@ else # Only set up Qt once.
     . @fix_qt_module_paths@
 
     # Build tools are often confused if QMAKE is unset.
-    export QMAKE=@qtbaseOut@/bin/qmake
+    export QMAKE=@out@/bin/qmake
 
     export QMAKEPATH=
 
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 5b4fd650fd78..aa7d7da3241d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -11,7 +11,7 @@
   perl,
   pkg-config,
   copyPathToStore,
-  makeSetupHook,
+  replaceVars,
   which,
   cmake,
   ninja,
@@ -333,13 +333,6 @@ stdenv.mkDerivation {
     # instead of "$out/${qtPluginPrefix}", breaking static plugin linking.
     qtPluginPrefix=${qtPluginPrefix} qtQmlPrefix=${qtQmlPrefix} \
       fixQtBuiltinPaths "$out" '*.pr?'
-
-    # @out@ would be automagically replaced inside makeSetupHook by the output of that derivation,
-    # but we need it to be the output of this derivation.
-    # Use a different placeholder and explicitly substitute this
-    # to keep compatibility with __structuredAttrs and avoid substituteAll.
-    substituteInPlace "''${!outputDev}/nix-support/setup-hook" \
-      --replace-fail "@qtbaseOut@" $out
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # FIXME: not sure why this isn't added automatically?
@@ -349,22 +342,19 @@ stdenv.mkDerivation {
 
   dontWrapQtApps = true;
 
-  setupHook =
-    let
-      hook = makeSetupHook {
-        name = "qtbase6-setup-hook";
-        substitutions = {
-          inherit
-            fix_qt_builtin_paths
-            fix_qt_module_paths
-            qtPluginPrefix
-            qtQmlPrefix
-            ;
-        };
-        meta.license = lib.licenses.mit;
-      } ../../hooks/qtbase-setup-hook.sh;
-    in
-    "${hook}/nix-support/setup-hook";
+  setupHooks = [
+    (replaceVars ../../hooks/qtbase-setup-hook.sh {
+      inherit
+        fix_qt_builtin_paths
+        fix_qt_module_paths
+        qtPluginPrefix
+        qtQmlPrefix
+        ;
+      # Left to the substituteAll that the fixupPhase runs on this file, which
+      # is what makes it this derivation's output rather than another's.
+      out = null;
+    })
+  ];
 
   passthru = {
     inherit qtPluginPrefix qtQmlPrefix;
