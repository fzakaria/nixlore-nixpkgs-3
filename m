From: "Sha1rholder" <main@sha1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiji: 20250514-1117 -> 20261215-1817
Date: Thu, 31 Dec 2026 13:22:01 +0000
Message-ID: <609825.patch.733561837d60@nixpkgs.nixlore.dev>
In-Reply-To: <609825@nixpkgs.nixlore.dev>
References: <609825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609825/commits/733561837d602b2cc80a1a74df33de7f30ce5b8f
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity gemini-neon, OpenAI Codex gpt-6.3-astra
---
 pkgs/by-name/fi/fiji/package.nix | 109 +++++++++++++++++++++++++------
 1 file changed, 90 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
index 8e6385ea541e..e6848ee277c3 100644
--- a/pkgs/by-name/fi/fiji/package.nix
+++ b/pkgs/by-name/fi/fiji/package.nix
@@ -4,24 +4,37 @@
   fetchurl,
   makeWrapper,
   autoPatchelfHook,
-  jdk11,
+  jdk21,
   makeDesktopItem,
   copyDesktopItems,
-  runtimeShell,
+  glib,
+  libGL,
+  libx11,
+  libxtst,
+  libxxf86vm,
+  pipewire,
+  runCommand,
   unzip,
   wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fiji";
-  version = "20250514-1117";
+  version = "20261215-1817";
 
   src = fetchurl {
-    url = "https://downloads.imagej.net/fiji/archive/${finalAttrs.version}/fiji-nojre.zip";
-    sha256 = "sha256-6rBL0KyrV8BRbvufXbAGhmnPgqXMyIESVHmV7CkH26g=";
+    url = "https://downloads.imagej.net/fiji/archive/latest/${finalAttrs.version}/fiji-latest-portable-nojava.zip";
+    hash = "sha256-juFxnkK0ntmGEYfuTFhtk97LMgZA6+2KygtJCwgXz5M=";
   };
 
   dontBuild = true;
+  strictDeps = true;
+
+  # Only unpack the native JARs and libraries for this platform.
+  unpackCmd = ''
+    unzip -q "$curSrc" -x 'Fiji/jars/*/*' 'Fiji/lib/*/*' &&
+    unzip -q "$curSrc" 'Fiji/jars/linux64/*' 'Fiji/lib/linux64/*'
+  '';
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -33,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ (lib.getLib stdenv.cc.cc) ];
 
+  # Jaunch loads libX11.so dynamically.
+  runtimeDependencies = [ libx11 ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "fiji";
@@ -49,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         "ImageProcessing"
       ];
       startupNotify = true;
-      startupWMClass = "fiji-Main";
+      startupWMClass = "sc-fiji-Fiji";
     })
   ];
 
@@ -60,27 +76,82 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,fiji,share/icons/hicolor/256x256/apps}
 
-    cp -R * $out/fiji
-    rm -f $out/fiji/jars/imagej-updater-*.jar
+    cp -R config images jars lib licenses luts macros plugins scripts WELCOME.md $out/fiji/
+    install -m755 fiji-linux-x64 $out/fiji/
+    find $out/fiji/config/jaunch -maxdepth 1 -name 'jaunch-*' ! -name 'jaunch-linux-x64' -delete
 
-    # Don't create a local desktop entry and avoid deprecated garbage
-    # collection option
-    cat <<EOF > $out/bin/.fiji-launcher-hack
-    #!${runtimeShell}
-    exec \$($out/fiji/ImageJ-linux64 --default-gc --dry-run "\$@")
-    EOF
-    chmod +x $out/bin/.fiji-launcher-hack
+    # Nix handles desktop integration, Java and updates. Fail if Jaunch's
+    # configuration changes so these overrides don't silently stop working.
+    config=$out/fiji/config/jaunch/fiji.toml
+    for pattern in '-Dscijava\.app\.executable=' '-Dscijava\.app\.java-version-recommended=' '--update|' '|apply-update'; do
+      if ! grep -q -- "$pattern" "$config"; then
+        echo "Missing $pattern in $config" >&2
+        exit 1
+      fi
+      sed -i "/$pattern/d" "$config"
+    done
 
-    makeWrapper $out/bin/.fiji-launcher-hack $out/bin/fiji \
-      --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
-      --set JAVA_HOME ${jdk11.home} \
-      ''${gappsWrapperArgs[@]}
+    # ImageJ's public API references updater classes. Removing the JARs
+    # breaks reflection in scripting languages such as Groovy.
+    cat <<'EOF' > $out/fiji/config/jaunch/extra-nix.toml
+    jaunch-version = 2
+    jvm.runtime-args = [
+      'JAVA:9+|--add-modules=javafx.swing',
+      '-Dscijava.plugin.blocklist=net.imagej.updater.*:net.imagej.ui.swing.updater.*:net.imagej.plugins.uploaders.*',
+    ]
+    EOF
 
     ln $out/fiji/images/icon.png $out/share/icons/hicolor/256x256/apps/fiji.png
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    # JavaFX and JOGL extract native libraries from JARs at runtime.
+    makeWrapper $out/fiji/fiji-linux-x64 $out/bin/fiji \
+      --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
+      --set JAVA_HOME ${jdk21.home} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          glib
+          libGL
+          libxtst
+          libxxf86vm
+          # AWT loads PipeWire dynamically for screen capture on Wayland.
+          pipewire
+        ]
+      } \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  passthru.tests.scripting =
+    runCommand "fiji-scripting-test"
+      {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      }
+      ''
+        export HOME="$TMPDIR"
+        export JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
+
+        cat > test.ijm <<'EOF'
+        newImage("test", "8-bit white", 12, 15, 1);
+        run("Invert");
+        print("pixel", getPixel(1, 1));
+        EOF
+        cat > test.groovy <<'EOF'
+        #@ net.imagej.ImageJ ij
+        assert !ij.plugin().getPlugins().any { it.className.startsWith("net.imagej.updater.") }
+        println("ImageJ " + ij.getVersion())
+        EOF
+
+        # Script errors can leave Fiji's exit status at zero.
+        fiji --headless --heap 1g -macro "$PWD/test.ijm" | tee macro.log
+        grep -Fxq 'pixel 0' macro.log
+        fiji --headless --heap 1g --run "$PWD/test.groovy" | tee groovy.log
+        grep -Eq '^ImageJ [0-9]+' groovy.log
+        touch "$out"
+      '';
+
   meta = {
     homepage = "https://imagej.net/software/fiji/";
     description = "Batteries-included distribution of ImageJ2, bundling a lot of plugins which facilitate scientific image analysis";
