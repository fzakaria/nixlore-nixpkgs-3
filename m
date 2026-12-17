From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] frama-c.gui: move from frama-c-gui
Date: Thu, 17 Dec 2026 16:44:55 +0000
Message-ID: <603834.patch.04c76762d9d6@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/04c76762d9d61e5d1cc6a8dd49ea0351ac2fb352
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217164455.VG8pSieVl7fMBVF14UctaAxLhfPQLoFvJnHuTnXj1Q4@z>

---
 .../0001-hard-code-framacBin.patch            |  42 ------
 pkgs/by-name/fr/frama-c-gui/package.nix       | 132 ------------------
 .../fr/frama-c/0001-hard-code-framacBin.patch |  42 ++++++
 pkgs/by-name/fr/frama-c/gui.nix               | 132 ++++++++++++++++++
 pkgs/by-name/fr/frama-c/package.nix           |   5 +
 pkgs/top-level/aliases.nix                    |   1 +
 6 files changed, 180 insertions(+), 174 deletions(-)
 delete mode 100644 pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch
 delete mode 100644 pkgs/by-name/fr/frama-c-gui/package.nix
 create mode 100644 pkgs/by-name/fr/frama-c/0001-hard-code-framacBin.patch
 create mode 100644 pkgs/by-name/fr/frama-c/gui.nix

diff --git a/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch b/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch
deleted file mode 100644
index 2c12535382ad..000000000000
--- a/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 13f701ab4d9b2667d02462c911b80503e775d63e Mon Sep 17 00:00:00 2001
-From: Lucas Ransan <lucas@ransan.fr>
-Date: Wed, 25 Nov 2026 17:16:18 +0100
-Subject: [PATCH] hard code framacBin
-
----
- src/frama-c/server.ts | 16 +---------------
- 1 file changed, 1 insertion(+), 15 deletions(-)
-
-diff --git a/src/frama-c/server.ts b/src/frama-c/server.ts
-index 4a9d62d44b..e3cf59d04b 100644
---- a/src/frama-c/server.ts
-+++ b/src/frama-c/server.ts
-@@ -476,24 +476,10 @@ function rsplit(s: string, delim: string): string[] {
- }
- 
- async function _launch(): Promise<void> {
--
--  // We assume that frama-c-gui is installed in './lib/frama-c/ivette',
--  // and frama-c is in './bin'.
--  // If that fails, we try 'frama-c' in the PATH.
--  const framacGuiDir = Path.dirname(window.electron.argv[0]);
--  const guiPathSuffix = Path.join("lib", "frama-c", "ivette");
--  const framacDirPrefix = framacGuiDir.endsWith(guiPathSuffix) ?
--    framacGuiDir.slice(0, -guiPathSuffix.length) : framacGuiDir;
--  let framacBin = Path.resolve(framacDirPrefix, "bin/frama-c");
--  if (!Fs.existsSync(framacBin)) {
--    // frama-c binary not in expected directory, assuming it is in PATH)
--    framacBin = 'frama-c';
--  }
--
-   let {
-     env,
-     working,
--    command = framacBin,
-+    command = '@framacBin@',
-     params,
-     sockdomain,
-     sockaddr,
--- 
-2.56.0
-
diff --git a/pkgs/by-name/fr/frama-c-gui/package.nix b/pkgs/by-name/fr/frama-c-gui/package.nix
deleted file mode 100644
index c9820fa24d4f..000000000000
--- a/pkgs/by-name/fr/frama-c-gui/package.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchYarnDeps,
-  yarn,
-  fixup-yarn-lock,
-  yarnConfigHook,
-  nodejs_24,
-  electron,
-  frama-c,
-  makeWrapper,
-  makeBinaryWrapper,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "frama-c-gui";
-  inherit (frama-c) version slang src;
-
-  __structuredAttrs = true;
-
-  sourceRoot = "${finalAttrs.src.name}/ivette";
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/ivette/yarn.lock";
-    hash = "sha256-U3WgbQvQcLyt8qK8JfMKHa+/1kwMampF4o/xOV3hrss=";
-  };
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    nodejs_24
-    yarn
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    makeBinaryWrapper
-  ];
-
-  patches = [
-    ./0001-hard-code-framacBin.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/frama-c/server.ts \
-      --subst-var-by framacBin "${lib.getExe frama-c}"
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    # From api.sh
-    ${lib.getExe frama-c} -server-tsc src
-
-    # Run configure.js and sandboxer.js
-    make pkg
-
-    # From src/dome/template/makefile:103
-    cp ./src/dome/template/react-virtualized.hacked.onScroll.js \
-      ./node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js
-
-    DOME=./src/dome DOME_ENV=app yarn --offline run build
-
-    # Workaround for Darwin
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
-
-    yarn --offline electron-builder --dir \
-      -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p "$out/share/lib/frama-c-gui"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/frama-c-gui"
-
-    install -Dm444 static/icon.png $out/share/icons/hicolor/512x512/apps/frama-c-gui.png
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/frama-c-gui" \
-      --add-flags "$out/share/lib/frama-c-gui/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags "--no-sandbox" \
-      --inherit-argv0
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r dist/mac*/'Frama-C GUI.app' "$out/Applications/Frama-C GUI.app"
-    makeWrapper "$out/Applications/Frama-C GUI.app/Contents/MacOS/Frama-C GUI" "$out/bin/frama-c-gui"
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
-    name = "frama-c-gui";
-    exec = "frama-c-gui";
-    icon = "frama-c-gui";
-    desktopName = "Frama-C GUI";
-    genericName = "Frama-C's GUI";
-    comment = finalAttrs.meta.description;
-    categories = [ "Development" ];
-    startupWMClass = "Frama-C GUI";
-  });
-
-  meta = {
-    description = "Graphical User Interface for Frama-C";
-    longDescription = ''
-      Ivette is the Graphical User Interface (GUI) of Frama-C. It
-      enables exploring code, augmented with several navigation tools
-      and highlighting modes; it allows launching, parametrizing and
-      visualizing analyses; and it allows combining them seamlessly,
-      taking full advantage of the multi-paradigm approach.
-    '';
-    homepage = "https://www.frama-c.com/html/ivette.html";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [
-      luc65r
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "frama-c-gui";
-  };
-})
diff --git a/pkgs/by-name/fr/frama-c/0001-hard-code-framacBin.patch b/pkgs/by-name/fr/frama-c/0001-hard-code-framacBin.patch
new file mode 100644
index 000000000000..2c12535382ad
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c/0001-hard-code-framacBin.patch
@@ -0,0 +1,42 @@
+From 13f701ab4d9b2667d02462c911b80503e775d63e Mon Sep 17 00:00:00 2001
+From: Lucas Ransan <lucas@ransan.fr>
+Date: Wed, 25 Nov 2026 17:16:18 +0100
+Subject: [PATCH] hard code framacBin
+
+---
+ src/frama-c/server.ts | 16 +---------------
+ 1 file changed, 1 insertion(+), 15 deletions(-)
+
+diff --git a/src/frama-c/server.ts b/src/frama-c/server.ts
+index 4a9d62d44b..e3cf59d04b 100644
+--- a/src/frama-c/server.ts
++++ b/src/frama-c/server.ts
+@@ -476,24 +476,10 @@ function rsplit(s: string, delim: string): string[] {
+ }
+ 
+ async function _launch(): Promise<void> {
+-
+-  // We assume that frama-c-gui is installed in './lib/frama-c/ivette',
+-  // and frama-c is in './bin'.
+-  // If that fails, we try 'frama-c' in the PATH.
+-  const framacGuiDir = Path.dirname(window.electron.argv[0]);
+-  const guiPathSuffix = Path.join("lib", "frama-c", "ivette");
+-  const framacDirPrefix = framacGuiDir.endsWith(guiPathSuffix) ?
+-    framacGuiDir.slice(0, -guiPathSuffix.length) : framacGuiDir;
+-  let framacBin = Path.resolve(framacDirPrefix, "bin/frama-c");
+-  if (!Fs.existsSync(framacBin)) {
+-    // frama-c binary not in expected directory, assuming it is in PATH)
+-    framacBin = 'frama-c';
+-  }
+-
+   let {
+     env,
+     working,
+-    command = framacBin,
++    command = '@framacBin@',
+     params,
+     sockdomain,
+     sockaddr,
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/fr/frama-c/gui.nix b/pkgs/by-name/fr/frama-c/gui.nix
new file mode 100644
index 000000000000..c9820fa24d4f
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c/gui.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchYarnDeps,
+  yarn,
+  fixup-yarn-lock,
+  yarnConfigHook,
+  nodejs_24,
+  electron,
+  frama-c,
+  makeWrapper,
+  makeBinaryWrapper,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frama-c-gui";
+  inherit (frama-c) version slang src;
+
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ivette";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/ivette/yarn.lock";
+    hash = "sha256-U3WgbQvQcLyt8qK8JfMKHa+/1kwMampF4o/xOV3hrss=";
+  };
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    nodejs_24
+    yarn
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
+  ];
+
+  patches = [
+    ./0001-hard-code-framacBin.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src/frama-c/server.ts \
+      --subst-var-by framacBin "${lib.getExe frama-c}"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # From api.sh
+    ${lib.getExe frama-c} -server-tsc src
+
+    # Run configure.js and sandboxer.js
+    make pkg
+
+    # From src/dome/template/makefile:103
+    cp ./src/dome/template/react-virtualized.hacked.onScroll.js \
+      ./node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js
+
+    DOME=./src/dome DOME_ENV=app yarn --offline run build
+
+    # Workaround for Darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    yarn --offline electron-builder --dir \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p "$out/share/lib/frama-c-gui"
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/frama-c-gui"
+
+    install -Dm444 static/icon.png $out/share/icons/hicolor/512x512/apps/frama-c-gui.png
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/frama-c-gui" \
+      --add-flags "$out/share/lib/frama-c-gui/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags "--no-sandbox" \
+      --inherit-argv0
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r dist/mac*/'Frama-C GUI.app' "$out/Applications/Frama-C GUI.app"
+    makeWrapper "$out/Applications/Frama-C GUI.app/Contents/MacOS/Frama-C GUI" "$out/bin/frama-c-gui"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
+    name = "frama-c-gui";
+    exec = "frama-c-gui";
+    icon = "frama-c-gui";
+    desktopName = "Frama-C GUI";
+    genericName = "Frama-C's GUI";
+    comment = finalAttrs.meta.description;
+    categories = [ "Development" ];
+    startupWMClass = "Frama-C GUI";
+  });
+
+  meta = {
+    description = "Graphical User Interface for Frama-C";
+    longDescription = ''
+      Ivette is the Graphical User Interface (GUI) of Frama-C. It
+      enables exploring code, augmented with several navigation tools
+      and highlighting modes; it allows launching, parametrizing and
+      visualizing analyses; and it allows combining them seamlessly,
+      taking full advantage of the multi-paradigm approach.
+    '';
+    homepage = "https://www.frama-c.com/html/ivette.html";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [
+      luc65r
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "frama-c-gui";
+  };
+})
diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index 8fb012a974de..c9c305e7ebec 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   darwin,
   fetchzip,
   makeBinaryWrapper,
@@ -111,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix OCAMLPATH : ${ocamlPath}:$out/lib/
     '';
 
+  passthru = {
+    gui = callPackage ./gui.nix { };
+  };
+
   meta = {
     description = "Extensible and collaborative platform dedicated to source-code analysis of C software";
     longDescription = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5027d4fb4935..61bddbd72393 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1020,6 +1020,7 @@ mapAliases {
   foxtrotgps = throw "'foxtrotgps' has been removed as it depended on the deprecated GTK2 engine and the archive GNOME 2 libglade."; # Added 2026-07-23
   fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
+  frama-c-gui = frama-c.gui; # Added 2026-12-17
   framac = warnAlias "'framac' has been renamed to 'frama-c'" frama-c; # Added 2026-04-24
   framesh = throw "'framesh' has been removed because it has been archived upstream on 2026-10-22"; # Added 2026-10-23
   framework-system-tools = throw "'framework-system-tools' has been renamed to/replaced by 'framework-tool'"; # Converted to throw 2025-10-27
