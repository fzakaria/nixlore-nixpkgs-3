From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eclipse-mat: configure the workspace and JVM in the launcher ini
Date: Fri, 14 Aug 2026 20:33:10 +0000
Message-ID: <552770.patch.32d62edecc72@nixpkgs.nixlore.dev>
In-Reply-To: <552770@nixpkgs.nixlore.dev>
References: <552770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552770/commits/32d62edecc725cbe5e49a6d3b077f7aa0b382213
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eclipse defaults to a workspace in the working directory. This prevents
startup in the read-only app bundle on Darwin and creates a workspace
wherever eclipse-mat is run on Linux.

Set the workspace, configuration directory and JVM in MemoryAnalyzer.ini
on both platforms. This covers Finder launches that bypass the wrapper
and avoids shell word splitting in home directories containing spaces.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 37 ++++++++++++++++---------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index ca009a3e19b5..affd1e04572a 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -37,6 +37,17 @@ stdenvNoCC.mkDerivation (
 
     inherit (stdenvNoCC.hostPlatform) system;
     source = sources.${system} or (throw "Unsupported system: ${system}");
+
+    iniDir = if stdenvNoCC.hostPlatform.isDarwin then "MemoryAnalyzer.app/Contents/Eclipse" else "mat";
+    launcherArgs = lib.concatStringsSep "\n" [
+      "-data"
+      "@user.home/.eclipse-mat/${finalAttrs.version}/workspace"
+      "-configuration"
+      "@user.home/.eclipse-mat/${finalAttrs.version}/configuration"
+      "-vm"
+      (lib.getExe' jdk "java")
+      "-vmargs"
+    ];
   in
   {
     pname = "eclipse-mat";
@@ -69,13 +80,18 @@ stdenvNoCC.mkDerivation (
       gtk3
     ];
 
-    # Keep the .app's notarized upstream signature valid
-    dontPatchShebangs = stdenvNoCC.hostPlatform.isDarwin;
-
     # The bundle ships JNA natives for every OS, so auditTmpdir finds Linux ELF
     # objects and calls patchelf, which does not exist on Darwin.
     noAuditTmpdir = stdenvNoCC.hostPlatform.isDarwin;
 
+    # Finder bypasses the wrapper, so configure the JVM and writable paths
+    # in the launcher ini on both platforms. On Darwin this invalidates the
+    # bundle's resource seal but leaves the executable unchanged.
+    postPatch = ''
+      substituteInPlace ${iniDir}/MemoryAnalyzer.ini \
+        --replace-fail '-vmargs' ${lib.escapeShellArg launcherArgs}
+    '';
+
     desktopItems = lib.optionals stdenvNoCC.hostPlatform.isLinux [
       (makeDesktopItem {
         name = "eclipse-mat";
@@ -99,10 +115,10 @@ stdenvNoCC.mkDerivation (
           mkdir -p $out/Applications
           cp -R MemoryAnalyzer.app $out/Applications/
 
-          makeWrapper $out/Applications/MemoryAnalyzer.app/Contents/MacOS/MemoryAnalyzer $out/bin/eclipse-mat \
-            --prefix PATH : ${lib.makeBinPath [ jdk ]} \
-            --set JAVA_HOME ${jdk.home} \
-            --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
+          # Not a symlink: the launcher finds its ini and startup jar relative
+          # to its own path, and fails silently when reached through one.
+          makeWrapper $out/Applications/MemoryAnalyzer.app/Contents/MacOS/MemoryAnalyzer \
+            $out/bin/eclipse-mat
 
           runHook postInstall
         ''
@@ -115,11 +131,7 @@ stdenvNoCC.mkDerivation (
 
           patchelf --set-interpreter ${bintools.dynamicLinker} $out/mat/MemoryAnalyzer
 
-          # Pass -configuration so that settings are written to ~/.eclipse-mat/<version>
-          # instead of the read-only store path.
           makeWrapper $out/mat/MemoryAnalyzer $out/bin/eclipse-mat \
-            --prefix PATH : ${lib.makeBinPath [ jdk ]} \
-            --set JAVA_HOME ${jdk.home} \
             --prefix LD_LIBRARY_PATH : ${
               lib.makeLibraryPath [
                 glib
@@ -128,8 +140,7 @@ stdenvNoCC.mkDerivation (
                 webkitgtk_4_1
               ]
             } \
-            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-            --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
+            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
 
           unzip -j -q mat/plugins/org.eclipse.mat.ui.rcp_*.jar "icons/memory_analyzer_*.png" -d icons
           for size in 32 48 64 128 256; do
