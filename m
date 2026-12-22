From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidequest: 1.4.2 -> 1.5.0, use electron from nixpkgs
Date: Tue, 22 Dec 2026 12:24:03 +0000
Message-ID: <605967.patch.af6433107faf@nixpkgs.nixlore.dev>
In-Reply-To: <605967@nixpkgs.nixlore.dev>
References: <605967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605967/commits/af6433107fafa5c63beff1147b4be992c6299383
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/si/sidequest/package.nix | 190 +++++++++-----------------
 1 file changed, 62 insertions(+), 128 deletions(-)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index b071aaf6eb3a..1867c92141ea 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -1,160 +1,94 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
-  buildFHSEnv,
+  android-tools,
+  asar,
   copyDesktopItems,
+  electron,
   makeDesktopItem,
   makeWrapper,
-  alsa-lib,
-  at-spi2-atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libgbm,
-  libGL,
-  nss,
-  nspr,
-  libdrm,
-  libxrandr,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcomposite,
-  libx11,
-  libxkbfile,
-  libxcb,
-  libxkbcommon,
-  libxshmfence,
-  pango,
-  systemdLibs,
-  icu,
-  openssl,
-  zlib,
-  bintools,
 }:
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sidequest";
-  version = "1.4.2";
+  version = "1.5.0";
 
-  sidequest = stdenv.mkDerivation {
-    inherit pname version;
+  src = fetchurl {
+    url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${finalAttrs.version}/SideQuest-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Awgd1aAtgXEymici+a8tgOh2HjY1smPAMjeNj8FCD7s=";
+  };
 
-    src = fetchurl {
-      url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";
-      hash = "sha256-1bCvcfnqpSkYt6csOzhzuDsofXT5x/Gy+TV7S7Sn4YA=";
-    };
+  strictDeps = true;
+  __structuredAttrs = true;
 
-    nativeBuildInputs = [
-      copyDesktopItems
-      makeWrapper
-    ];
+  nativeBuildInputs = [
+    asar
+    copyDesktopItems
+    makeWrapper
+  ];
 
-    desktopItems = [
-      (makeDesktopItem {
-        name = "sidequest";
-        exec = "sidequest";
-        icon = "sidequest";
-        desktopName = "SideQuest";
-        genericName = "VR App Store";
-        categories = [
-          "Settings"
-          "PackageManager"
-        ];
-      })
-    ];
+  postPatch = ''
+    asar extract resources/app.asar app
 
-    installPhase = ''
-      runHook preInstall
+    # Use our resources instead of the ones next to the Electron binary
+    substituteInPlace app/dist-electron/{bundled-resources,main,native-adb}.js \
+      --replace-fail "process.resourcesPath" "'$out/share/sidequest'"
 
-      mkdir -p "$out/libexec" "$out/bin"
-      cp --recursive . "$out/libexec/sidequest"
-      ln -s "$out/libexec/sidequest/sidequest" "$out/bin/sidequest"
-      install -Dm644 resources/icon.png $out/share/icons/hicolor/512x512/apps/sidequest.png
+    # The microphone relay starts the app again, which needs the app path
+    # because we don't ship our own Electron binary
+    substituteInPlace app/dist-electron/main.js \
+      --replace-fail "if (!electron_1.app.isPackaged)
+            args.push(electron_1.app.getAppPath());" "args.push(electron_1.app.getAppPath());"
 
-      runHook postInstall
-    '';
+    # Updates are managed by Nix
+    substituteInPlace app/dist-electron/updater.js \
+      --replace-fail "return electron_1.app.isPackaged && !process.env['FLATPAK_ID'];" "return false;"
+  '';
 
-    postFixup = ''
-      patchelf \
-        --set-interpreter "${bintools.dynamicLinker}" \
-        --set-rpath "${
-          lib.makeLibraryPath [
-            alsa-lib
-            at-spi2-atk
-            cairo
-            cups
-            dbus
-            expat
-            gdk-pixbuf
-            glib
-            gtk3
-            libgbm
-            libGL
-            nss
-            nspr
-            libdrm
-            libx11
-            libxcb
-            libxcomposite
-            libxdamage
-            libxext
-            libxfixes
-            libxrandr
-            libxshmfence
-            libxkbcommon
-            libxkbfile
-            pango
-            (lib.getLib stdenv.cc.cc)
-            systemdLibs
-          ]
-        }:$out/libexec/sidequest" \
-        --add-needed libGL.so.1 \
-        "$out/libexec/sidequest/sidequest"
-    '';
-  };
-in
-buildFHSEnv {
-  inherit pname version;
+  installPhase = ''
+    runHook preInstall
 
-  targetPkgs = pkgs: [
-    sidequest
-    # Needed in the environment on runtime, to make QuestSaberPatch work
-    icu
-    openssl
-    zlib
-    libxkbcommon
-    libxshmfence
-  ];
+    mkdir -p $out/share/sidequest/platform-tools
+    asar pack app $out/share/sidequest/app.asar
+    cp resources/{adb-pairing-bridge.jar,icon.png,quest-mic-relay.apk} $out/share/sidequest
+    ln -s ${lib.getExe' android-tools "adb"} $out/share/sidequest/platform-tools/adb
+    install -Dm644 resources/icon.png $out/share/icons/hicolor/512x512/apps/sidequest.png
 
-  extraInstallCommands = ''
-    ln -s ${sidequest}/share "$out/share"
-  '';
+    makeWrapper ${lib.getExe electron} $out/bin/sidequest \
+      --add-flags $out/share/sidequest/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --inherit-argv0
 
-  runScript = "sidequest";
+    runHook postInstall
+  '';
 
-  passthru = {
-    inherit (sidequest) src;
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sidequest";
+      exec = "sidequest %U";
+      icon = "sidequest";
+      desktopName = "SideQuest";
+      genericName = "VR App Store";
+      categories = [
+        "Settings"
+        "PackageManager"
+      ];
+      mimeTypes = [ "x-scheme-handler/sidequest" ];
+    })
+  ];
 
   meta = {
     description = "Open app store and side-loading tool for Android-based VR devices such as the Oculus Go, Oculus Quest or Moverio BT 300";
     homepage = "https://github.com/SideQuestVR/SideQuest";
     downloadPage = "https://github.com/SideQuestVR/SideQuest/releases";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       joepie91
       rvolosatovs
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "sidequest";
-    knownVulnerabilities = [
-      "Uses EOL Electron 41, many known CVEs."
-    ];
   };
-}
+})
