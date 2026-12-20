From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Sun, 20 Dec 2026 20:31:11 +0000
Message-ID: <593389.r6432337444@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#pullrequestreview-6432337444
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220203111.7YhW1K9qm-AHfRPPCKTrHMavMKprfSwfb6Elhkg_4es@z>

Changes requested.

Tested on aarch64-darwin (M2, macOS 27.2): logged in to Epic, then installed and played Graveyard Keeper (Windows version) through Game Porting Toolkit. x86_64-linux and aarch64-linux still build and pass their tests.

Commits, if you'd rather cherry-pick:

https://github.com/iedame/nixpkgs/commit/e09dabc034f550c743b0a9ff2ed5fb88732ec9ae
https://github.com/iedame/nixpkgs/commit/834325452952bad5e1b8e608cca4ff7a045ba5f2

The first one should also fix helper lookup on aarch64-linux, but I haven't run it there. On darwin heroic is just heroic-unwrapped, so extraPkgs and the other wrapper options do nothing. Most of the diff is indentation; https://github.com/iedame/nixpkgs/commit/834325452952bad5e1b8e608cca4ff7a045ba5f2?w=1 shows the real changes.

Full diff (darwin support and arm64 helper fix)
```diff
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index cb8a8a7d54b3..424777872c34 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -30,19 +30,26 @@ let
   # Electron version: devDependencies.electron in upstream package.json
   electron = electron_45;
   epic-integration = callPackage ./epic-integration.nix { };
-  helpersDir = "$out/share/heroic/resources/app.asar.unpacked/build/bin";
+  resourcesDir =
+    if stdenv.hostPlatform.isDarwin then
+      "$out/Applications/Heroic.app/Contents/Resources"
+    else
+      "$out/share/heroic/resources";
+  helpersDir = "${resourcesDir}/app.asar.unpacked/build/bin";
   # Helper versions: RELEASE_TAGS in upstream meta/downloadHelperBinaries.ts
-  linuxHelpers = lib.concatMapStringsSep " " lib.getExe [
-    aurelia
-    butler
-    comet-gog
-    gogdl
-    legendary-gl
-    nile
-    vulkan-helper
-  ];
-  # Heroic looks up helpers by Node's arch name (x64, arm64).
-  linuxHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/linux";
+  nativeHelpers = lib.concatMapStringsSep " " lib.getExe (
+    [
+      aurelia
+      butler
+      comet-gog
+      gogdl
+      legendary-gl
+      nile
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ vulkan-helper ]
+  );
+  # Heroic looks up helpers by Node's arch (x64, arm64) and platform (linux, darwin) names.
+  nativeHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/${stdenv.hostPlatform.node.platform}";
   # Pinned, because our FODs are not guaranteed to be stable between major versions.
   pnpm = pnpm_12;
 in
@@ -68,10 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Our helpers are added after packing, so they aren't in the asar's file list.
+    # Look for them on disk, or Heroic falls back to the x64 directory on arm64.
+    substituteInPlace src/backend/utils.ts \
+      --replace-fail "existsSync(archSpecificPath)" "existsSync(fixAsarPath(archSpecificPath))"
+    # GNU arch from coreutils doesn't have -x86_64, so Rosetta is never found if it comes first in PATH.
+    substituteInPlace src/backend/utils.ts \
+      --replace-fail "'arch -x86_64" "'/usr/bin/arch -x86_64"
     substituteInPlace src/frontend/screens/Game/GameSubMenu/__tests__/GameSubMenu.test.tsx \
       --replace-fail "frontend/helpers/steamPrefix" "common/steamPrefix"
     substituteInPlace src/frontend/screens/Settings/sections/LogSettings/__tests__/LogSettings.test.tsx \
       --replace-fail "sideloadedLibrary: []" "humbleBundle: { library: [] }, sideloadedLibrary: []"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # These expect Flatpak Steam and Proton, which only exist on Linux
+    rm src/backend/__tests__/config_steam_path.test.ts
+    rm src/backend/wine/manager/__tests__/architecture.test.ts
   '';
 
   nativeBuildInputs = [
@@ -79,8 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     pnpm
     makeWrapper
-    desktop-file-utils
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ desktop-file-utils ];
 
   # Stop the electron npm package from downloading its binary; we use nixpkgs' electron.
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -88,14 +107,19 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # electronDist needs to be writable on darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
     pnpm --offline build
     # npmRebuild: Heroic has no native modules, so skip rebuilding them for electron.
     pnpm --offline electron-builder \
       --dir \
-      -c.electronDist=${electron.dist} \
+      -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version} \
       -c.extraMetadata.desktopName=${appId}.desktop \
-      -c.npmRebuild=false
+      -c.npmRebuild=false \
+      -c.mac.identity=null
 
     runHook postBuild
   '';
@@ -116,41 +140,60 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     # Skip default_app.asar and app-update.yml; unused with nixpkgs' electron.
-    mkdir -p $out/share/heroic/resources
-    cp -r dist/*-unpacked/resources/app.asar{,.unpacked} $out/share/heroic/resources
+    mkdir -p ${resourcesDir}
+    cp -r dist/*-unpacked/resources/app.asar{,.unpacked} ${resourcesDir}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r dist/mac*/Heroic.app $out/Applications
+  ''
+  + ''
 
     runHook postInstall
   '';
 
-  postInstall = ''
-    # Upstream's desktop file targets the Flatpak's heroic-run wrapper.
-    desktop-file-install --dir $out/share/applications \
-      --set-key=Exec --set-value="heroic %u" \
-      --set-key=StartupWMClass --set-value=${appId} \
-      flatpak/${appId}.desktop
-    for icon in public/icons/*.png; do
-      install -Dm644 $icon $out/share/icons/hicolor/$(basename $icon .png)/apps/${appId}.png
-    done
-
-    # Replace the bundled helper binaries with ours.
-    rm -r ${helpersDir}
-    install -d ${linuxHelpersDir} ${helpersDir}/x64/win32
-    ln -st ${linuxHelpersDir} ${linuxHelpers}
-
-    # Copied, not symlinked, so Windows programs under Wine/Proton aren't confused.
-    cp -t ${helpersDir}/x64/win32 \
-      ${comet-gog.dummy-service}/GalaxyCommunication.exe \
-      ${epic-integration}/EpicGamesLauncher.exe
-
-    makeWrapper ${lib.getExe electron} $out/bin/heroic "''${makeWrapperArgs[@]}"
-  '';
-
-  doInstallCheck = true;
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Upstream's desktop file targets the Flatpak's heroic-run wrapper.
+      desktop-file-install --dir $out/share/applications \
+        --set-key=Exec --set-value="heroic %u" \
+        --set-key=StartupWMClass --set-value=${appId} \
+        flatpak/${appId}.desktop
+      for icon in public/icons/*.png; do
+        install -Dm644 $icon $out/share/icons/hicolor/$(basename $icon .png)/apps/${appId}.png
+      done
+
+      # The source bundles a prebuilt vulkan-helper for Linux, use ours instead.
+      rm -r ${helpersDir}
+    ''
+    + ''
+      install -d ${nativeHelpersDir} ${helpersDir}/x64/win32
+      ln -st ${nativeHelpersDir} ${nativeHelpers}
+
+      # Copied, not symlinked, so Windows programs under Wine/Proton aren't confused.
+      cp -t ${helpersDir}/x64/win32 \
+        ${comet-gog.dummy-service}/GalaxyCommunication.exe \
+        ${epic-integration}/EpicGamesLauncher.exe
+
+      makeWrapper ${
+        if stdenv.hostPlatform.isDarwin then
+          "$out/Applications/Heroic.app/Contents/MacOS/Heroic"
+        else
+          lib.getExe electron
+      } $out/bin/heroic "''${makeWrapperArgs[@]}"
+    '';
+
+  # Electron aborts in the darwin build sandbox
+  doInstallCheck = stdenv.hostPlatform.isLinux;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   makeWrapperArgs = [
     "--inherit-argv0"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "--set"
     "ELECTRON_FORCE_IS_PACKAGED"
     "1"
@@ -196,8 +239,8 @@ stdenv.mkDerivation (finalAttrs: {
       DieracDelta
       baksa
     ];
-    # Heroic may work on nix-darwin, but it needs a dedicated maintainer for the platform.
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 0cfec54e981a..f457db59400c 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   steam,
   heroic-unwrapped,
 
@@ -13,83 +14,87 @@
   extraBwrapArgs ? [ ],
 }:
 
-steam.buildRuntimeEnv {
-  pname = "heroic";
-  inherit (heroic-unwrapped) version meta;
+# The Steam runtime environment only exists on Linux and isn't needed on darwin.
+if stdenv.hostPlatform.isDarwin then
+  heroic-unwrapped
+else
+  steam.buildRuntimeEnv {
+    pname = "heroic";
+    inherit (heroic-unwrapped) version meta;
 
-  runScript = "heroic ${commandLineArgs}";
+    runScript = "heroic ${commandLineArgs}";
 
-  extraPkgs =
-    pkgs:
-    [
-      heroic-unwrapped
-      pkgs.cabextract
-      pkgs.curl
-      pkgs.dpkg
-      pkgs.rsync
-      pkgs.unzip
-      # winetricks and heroic look for `7z`
-      (pkgs.runCommand "7zz-compat" { } ''
-        mkdir -p $out/bin
-        ln -s ${lib.getExe pkgs._7zz} $out/bin/7z
-        ln -s ${lib.getExe pkgs._7zz} $out/bin/7za
-        ln -s ${lib.getExe pkgs._7zz} $out/bin/7zz
-      '')
-    ]
-    ++ extraPkgs pkgs;
+    extraPkgs =
+      pkgs:
+      [
+        heroic-unwrapped
+        pkgs.cabextract
+        pkgs.curl
+        pkgs.dpkg
+        pkgs.rsync
+        pkgs.unzip
+        # winetricks and heroic look for `7z`
+        (pkgs.runCommand "7zz-compat" { } ''
+          mkdir -p $out/bin
+          ln -s ${lib.getExe pkgs._7zz} $out/bin/7z
+          ln -s ${lib.getExe pkgs._7zz} $out/bin/7za
+          ln -s ${lib.getExe pkgs._7zz} $out/bin/7zz
+        '')
+      ]
+      ++ extraPkgs pkgs;
 
-  extraLibraries =
-    pkgs:
-    with pkgs;
-    [
-      alsa-lib
-      cups
-      dbus
-      fontconfig
-      freetype
-      gnutls
-      gst_all_1.gst-libav
-      gst_all_1.gst-plugins-bad
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-      gst_all_1.gst-plugins-ugly
-      gst_all_1.gstreamer
-      libgphoto2
-      libkrb5
-      libpcap
-      libpulseaudio
-      libusb1
-      libv4l
-      libxkbcommon
-      libx11
-      libxcomposite
-      libxcursor
-      libxext
-      libxfixes
-      libxi
-      libxinerama
-      libxrandr
-      libxrender
-      ocl-icd
-      SDL2
-      sane-backends
-      unixodbc
-      wayland
-    ]
-    ++ extraLibraries pkgs;
+    extraLibraries =
+      pkgs:
+      with pkgs;
+      [
+        alsa-lib
+        cups
+        dbus
+        fontconfig
+        freetype
+        gnutls
+        gst_all_1.gst-libav
+        gst_all_1.gst-plugins-bad
+        gst_all_1.gst-plugins-base
+        gst_all_1.gst-plugins-good
+        gst_all_1.gst-plugins-ugly
+        gst_all_1.gstreamer
+        libgphoto2
+        libkrb5
+        libpcap
+        libpulseaudio
+        libusb1
+        libv4l
+        libxkbcommon
+        libx11
+        libxcomposite
+        libxcursor
+        libxext
+        libxfixes
+        libxi
+        libxinerama
+        libxrandr
+        libxrender
+        ocl-icd
+        SDL2
+        sane-backends
+        unixodbc
+        wayland
+      ]
+      ++ extraLibraries pkgs;
 
-  inherit
-    extraEnv
-    extraProfile
-    extraPreBwrapCmds
-    extraBwrapArgs
-    ;
+    inherit
+      extraEnv
+      extraProfile
+      extraPreBwrapCmds
+      extraBwrapArgs
+      ;
 
-  privateTmp = false;
+    privateTmp = false;
 
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    ln -s ${heroic-unwrapped}/share/applications $out/share
-    ln -s ${heroic-unwrapped}/share/icons $out/share
-  '';
-}
+    extraInstallCommands = ''
+      mkdir -p $out/share
+      ln -s ${heroic-unwrapped}/share/applications $out/share
+      ln -s ${heroic-unwrapped}/share/icons $out/share
+    '';
+  }
```
