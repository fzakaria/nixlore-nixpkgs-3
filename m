From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime.denshi: init at 3.10.5
Date: Thu, 26 Feb 2026 11:19:04 +0000
Message-ID: <494341.patch.cf8b17bc68c8@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341/commits/cf8b17bc68c879d7883f63d590d765a31c6dfd1e
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/electron.nix    | 204 ++++++++++++++++++++++++
 pkgs/by-name/se/seanime/fix-paths.patch |  36 +++++
 pkgs/by-name/se/seanime/mpv-prism.nix   |  68 ++++++++
 pkgs/by-name/se/seanime/package.nix     | 202 ++++++++++++++++++++---
 4 files changed, 488 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/se/seanime/electron.nix
 create mode 100644 pkgs/by-name/se/seanime/fix-paths.patch
 create mode 100644 pkgs/by-name/se/seanime/mpv-prism.nix

diff --git a/pkgs/by-name/se/seanime/electron.nix b/pkgs/by-name/se/seanime/electron.nix
new file mode 100644
index 000000000000..83c140b038f5
--- /dev/null
+++ b/pkgs/by-name/se/seanime/electron.nix
@@ -0,0 +1,204 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  fetchurl,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  gtk4,
+  unzip,
+  at-spi2-atk,
+  libdrm,
+  libgbm,
+  libxkbcommon,
+  libxshmfence,
+  libGL,
+  vulkan-loader,
+  alsa-lib,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  nss,
+  nspr,
+  libxrandr,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcomposite,
+  libx11,
+  libxkbfile,
+  libxcb,
+  pango,
+  systemd,
+  pciutils,
+  libnotify,
+  pipewire,
+  libsecret,
+  libpulseaudio,
+  speechd-minimal,
+}:
+let
+  pname = "electron";
+
+  version = "42.4.0";
+  hashes = {
+    x86_64-linux = "sha256-6RtRWvTBhwzPGTvSGbKwtmwkgPExVkja8py/B+lRPhY=";
+    aarch64-darwin = "sha256-ye2vp/aDfX1at1emnH+t59JwRDRJa+lgktfkyXX3pJ8=";
+  };
+
+  meta = {
+    description = "Cross platform desktop application shell";
+    homepage = "https://github.com/electron/electron";
+    license = lib.licenses.mit;
+    mainProgram = "electron";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
+    knownVulnerabilities = lib.optional (lib.versionOlder version "40.0.0") "Electron version ${version} is EOL";
+  };
+
+  fetcher =
+    vers: tag: hash:
+    fetchurl {
+      url = "https://seanime.app/assets/electron/v${vers}/electron-v${vers}-${tag}.zip";
+      sha256 = hash;
+    };
+
+  tags = {
+    x86_64-linux = "linux-x64";
+    aarch64-darwin = "darwin-arm64";
+  };
+
+  get = as: platform: as.${platform.system} or (throw "Unsupported system: ${platform.system}");
+
+  common = platform: {
+    inherit pname version meta;
+    src = fetcher version (get tags platform) (get hashes platform);
+  };
+
+  electronLibPath = lib.makeLibraryPath [
+    alsa-lib
+    at-spi2-atk
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    gtk4
+    nss
+    nspr
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxkbfile
+    pango
+    pciutils
+    stdenv.cc.cc
+    systemd
+    libnotify
+    pipewire
+    libsecret
+    libpulseaudio
+    speechd-minimal
+    libdrm
+    libgbm
+    libxkbcommon
+    libxshmfence
+    libGL
+    vulkan-loader
+  ];
+
+  linux = finalAttrs: {
+    buildInputs = [
+      glib
+      gtk3
+      gtk4
+    ];
+
+    nativeBuildInputs = [
+      unzip
+      makeWrapper
+      wrapGAppsHook3
+    ];
+
+    dontUnpack = true;
+    dontBuild = true;
+
+    installPhase = ''
+      mkdir -p $out/libexec/electron
+      unzip -d $out/libexec/electron $src
+      chmod u-x $out/libexec/electron/*.so*
+    '';
+
+    # We don't want to wrap the contents of $out/libexec automatically
+    dontWrapGApps = true;
+
+    preFixup = ''
+      makeWrapper "$out/libexec/electron/electron" $out/bin/electron \
+        "''${gappsWrapperArgs[@]}"
+    '';
+
+    postFixup = ''
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${electronLibPath}:$out/libexec/electron" \
+        $out/libexec/electron/electron \
+        $out/libexec/electron/chrome_crashpad_handler
+
+      # patch libANGLE
+      patchelf \
+        --set-rpath "${
+          lib.makeLibraryPath [
+            libGL
+            pciutils
+            vulkan-loader
+          ]
+        }" \
+        $out/libexec/electron/lib*GL*
+
+      # replace bundled vulkan-loader
+      rm "$out/libexec/electron/libvulkan.so.1"
+      ln -s -t "$out/libexec/electron" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+    '';
+
+    passthru.dist = finalAttrs.finalPackage + "/libexec/electron";
+
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+
+  darwin = finalAttrs: {
+    nativeBuildInputs = [
+      makeWrapper
+      unzip
+    ];
+
+    buildCommand = ''
+      mkdir -p $out/Applications
+      unzip $src
+      mv Electron.app $out/Applications
+      mkdir -p $out/bin
+      makeWrapper $out/Applications/Electron.app/Contents/MacOS/Electron $out/bin/electron
+    '';
+
+    passthru.dist = finalAttrs.finalPackage + "/Applications";
+  };
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  lib.recursiveUpdate (common stdenv.hostPlatform) (
+    (if stdenv.hostPlatform.isDarwin then darwin else linux) finalAttrs
+  )
+)
diff --git a/pkgs/by-name/se/seanime/fix-paths.patch b/pkgs/by-name/se/seanime/fix-paths.patch
new file mode 100644
index 000000000000..49f6ba2f4897
--- /dev/null
+++ b/pkgs/by-name/se/seanime/fix-paths.patch
@@ -0,0 +1,36 @@
+diff --git a/src/main/index.ts b/src/main/index.ts
+index c4a19fa..81a1ee8 100644
+--- a/src/main/index.ts
++++ b/src/main/index.ts
+@@ -657,7 +657,7 @@ async function launchSeanimeServer(isRestart: boolean): Promise<void> {
+             binaryPath = path.join(app.getAppPath(), "binaries", binaryName)
+         } else {
+             // In production, use the resources path
+-            binaryPath = path.join(process.resourcesPath, "binaries", binaryName)
++            binaryPath = "SEANIME_BIN"
+         }
+ 
+         logStartupEvent("Using binary", `${binaryPath} (${process.arch})`)
+@@ -671,14 +671,14 @@ async function launchSeanimeServer(isRestart: boolean): Promise<void> {
+         }
+ 
+         // Make binary executable (for macOS/Linux)
+-        if (process.platform !== "win32") {
+-            try {
+-                fs.chmodSync(binaryPath, "755")
+-            }
+-            catch (error) {
+-                logger.server.error("Failed to make binary executable", formatError(error))
+-            }
+-        }
++        // if (process.platform !== "win32") {
++        //     try {
++        //         fs.chmodSync(binaryPath, "755")
++        //     }
++        //     catch (error) {
++        //         logger.server.error("Failed to make binary executable", formatError(error))
++        //     }
++        // }
+ 
+         // Arguments
+         const args: string[] = []
diff --git a/pkgs/by-name/se/seanime/mpv-prism.nix b/pkgs/by-name/se/seanime/mpv-prism.nix
new file mode 100644
index 000000000000..a063f0c69548
--- /dev/null
+++ b/pkgs/by-name/se/seanime/mpv-prism.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  glib,
+  libGL,
+  libgbm,
+  libva,
+}:
+
+let
+  version = "0.1.9"; # pinned in mpv-prism.lock.json at repo root, bump alongside seanime
+
+  sources = {
+    x86_64-linux = fetchzip {
+      url = "https://seanime.app/assets/mpv-prism/${version}/native/linux-x64.tar.gz";
+      hash = "sha256-jYFTXI03VBBGGk/bRVOYYBazFZYyifKtOZdW1Xs+Ubk=";
+      stripRoot = false;
+    };
+    aarch64-darwin = fetchzip {
+      url = "https://seanime.app/assets/mpv-prism/${version}/native/darwin-arm64.tar.gz";
+      hash = "sha256-ftD1RLTmGRpqZk54d7162d4eMGGD1YbmRgoNQRka/YY=";
+      stripRoot = false;
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "mpv-prism-electron-native";
+  inherit version;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "mpv-prism: unsupported system ${stdenv.hostPlatform.system}");
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    glib
+    libGL
+    libgbm
+    libva
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r . "$out/"
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    rm -f "$out"/{libglib-2.0.so.0,libEGL.so.1,libGLESv2.so.2,libgbm.so.1,libva.so.2,libva-drm.so.2,libva-x11.so.2}
+  '';
+
+  meta = {
+    description = "Prebuilt libmpv native module for Seanime's mpv-prism player";
+    homepage = "https://seanime.app";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index 91bc14c435e2..7eeab58075c4 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -1,44 +1,75 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
+  buildNpmPackage,
   ffmpeg,
   makeBinaryWrapper,
-  nodejs,
-  npmHooks,
   fetchNpmDeps,
   nix-update-script,
+  stdenv,
+
+  makeDesktopItem,
+  copyDesktopItems,
+  callPackage,
+  # we use the same electron as upstream
+  denshi-electron ? callPackage ./electron.nix { },
+  mpv-prism ? callPackage ./mpv-prism.nix { },
 }:
-buildGoModule (finalAttrs: {
-  pname = "seanime";
+let
   version = "3.10.5";
-
   src = fetchFromGitHub {
     owner = "5rahim";
     repo = "seanime";
-    tag = "v${finalAttrs.version}";
+    tag = "v${version}";
     hash = "sha256-UBHHFP64HFrTwf3rIxj+YZltUIPj+iTGaXXHFXZPMHU=";
   };
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    nodejs
-    npmHooks.npmConfigHook
-  ];
+  mpvPrismTarget = if stdenv.hostPlatform.isDarwin then "darwin-arm64" else "linux-x64";
+
+  seanime-web =
+    {
+      npmBuildScript ? "build",
+      installPhase ? ''
+        runHook preInstall
 
-  env = {
-    npmRoot = "seanime-web";
-    npmDeps = fetchNpmDeps {
-      src = "${finalAttrs.src}/seanime-web";
-      hash = "sha256-ZDogHic2RFOjAKgiEWwNg3kSiaq5HVquqetQcNFyvA4=";
+        mkdir $out
+        cp -r seanime-web/out $out/web
+
+        runHook postInstall
+      '',
+    }:
+    buildNpmPackage {
+      pname = "seanime-web";
+      inherit
+        src
+        version
+        npmBuildScript
+        installPhase
+        ;
+
+      patches = [ ./default-disable-update-check.patch ];
+
+      npmBuildFlags = [
+        "--prefix"
+        "seanime-web"
+      ];
+
+      npmRoot = "seanime-web";
+      npmDeps = fetchNpmDeps {
+        src = "${src}/seanime-web";
+        hash = "sha256-ZDogHic2RFOjAKgiEWwNg3kSiaq5HVquqetQcNFyvA4=";
+      };
     };
-  };
+in
+buildGo127Module (finalAttrs: {
+  pname = "seanime";
+  inherit src version;
 
-  patches = [ ./default-disable-update-check.patch ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   preBuild = ''
-    npm run build --prefix seanime-web
-    cp -r seanime-web/out web
+    cp -r ${seanime-web { }}/web .
 
     # .github scripts redeclare main
     rm -rf .github
@@ -61,6 +92,130 @@ buildGoModule (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
   '';
 
+  passthru.denshi = buildNpmPackage {
+    pname = "seanime-denshi";
+
+    inherit src version;
+
+    sourceRoot = "${src.name}/seanime-denshi";
+
+    npmDepsHash = "sha256-4b+7HaSIBFmZBRpj/8Rlu9G9jaG59BZoeeSynveSFv0=";
+
+    nativeBuildInputs = [
+      copyDesktopItems
+    ];
+
+    patches = [ ./fix-paths.patch ];
+
+    postPatch = ''
+      substituteInPlace src/main/index.ts --replace-fail SEANIME_BIN ${lib.getExe finalAttrs.finalPackage}
+    '';
+
+    preBuild = ''
+      cp -r ${
+        seanime-web {
+          npmBuildScript = "build:denshi";
+          installPhase = ''
+            runHook preInstall
+
+            mkdir $out
+            cp -r seanime-web/out-denshi $out/web-denshi
+
+            runHook postInstall
+          '';
+        }
+      }/web-denshi .
+    '';
+
+    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+    npmRebuildFlags = [ "--ignore-scripts" ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      npm run build:main
+
+      mkdir native-builds
+      cp -r ${mpv-prism}/. native-builds/${mpvPrismTarget}/
+
+      ${
+        if stdenv.hostPlatform.isDarwin then
+          ''
+            cp -r ${denshi-electron.dist}/Electron.app ./
+            find ./Electron.app -name 'Info.plist' -exec chmod +rw {} \;
+
+            npm exec electron-builder -- \
+              --dir \
+              -c.mac.identity=null \
+              -c.electronDist=./ \
+              -c.electronVersion=${denshi-electron.version} \
+              -c.extraMetadata.version=v${finalAttrs.version}
+          ''
+        else
+          ''
+            npm exec electron-builder -- \
+              --dir \
+              -c.electronDist=${denshi-electron.dist} \
+              -c.electronVersion=${denshi-electron.version} \
+              -c.extraMetadata.version=v${finalAttrs.version}
+          ''
+      }
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ${
+        if stdenv.hostPlatform.isDarwin then
+          ''
+            mkdir -p $out/{Applications,bin}
+            cp -r dist/mac*/"Seanime Denshi.app" $out/Applications
+            makeWrapper "$out/Applications/Seanime Denshi.app/Contents/MacOS/Seanime Denshi" $out/bin/seanime-denshi
+          ''
+        else
+          ''
+            mkdir -p $out/share/seanime-denshi
+            cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/seanime-denshi
+
+            makeWrapper ${lib.getExe denshi-electron} $out/bin/seanime-denshi \
+              --add-flags $out/share/seanime-denshi/resources/app.asar \
+              --chdir "$out/share/seanime-denshi/resources" \
+              --inherit-argv0
+
+            for size in 16 18 24 32 48 64 128 256 512 1024; do
+              install -Dm644 "assets/"$size"x"$size".png" "$out/share/icons/hicolor/"$size"x"$size"/apps/seanime-denshi.png"
+            done
+          ''
+      }
+
+      runHook postInstall
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "seanime-denshi";
+        type = "Application";
+        desktopName = "Seanime Denshi";
+        comment = "Desktop client for Seanime.";
+        icon = "seanime-denshi";
+        exec = "seanime-denshi";
+        categories = [
+          "AudioVideo"
+          "Player"
+          "Video"
+        ];
+      })
+    ];
+
+    meta.platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -69,6 +224,9 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/5rahim/seanime/blob/main/CHANGELOG.md";
     mainProgram = "seanime";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ thegu5 ];
+    maintainers = with lib.maintainers; [
+      ern775
+      thegu5
+    ];
   };
 })
