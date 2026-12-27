From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: expose Electron channels separately from Phoenix
Date: Sun, 27 Dec 2026 17:17:02 +0000
Message-ID: <608133.patch.70b1ddfd11f1@nixpkgs.nixlore.dev>
In-Reply-To: <608133@nixpkgs.nixlore.dev>
References: <608133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608133/commits/70b1ddfd11f190d7cd5117ccc6e1b19d7648e329
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/NixOS/nixpkgs/issues/583381
---
 pkgs/by-name/di/discord-canary/package.nix    |   6 -
 .../di/discord-development/package.nix        |   6 -
 .../di/discord-electron-canary/package.nix    |   6 +
 .../discord-electron-development/package.nix  |   8 +
 .../di/discord-electron-ptb/package.nix       |   6 +
 pkgs/by-name/di/discord-electron/darwin.nix   | 146 ++++
 .../disable-breaking-updates.py               |  68 ++
 pkgs/by-name/di/discord-electron/linux.nix    | 311 ++++++++
 pkgs/by-name/di/discord-electron/metadata.nix | 104 +++
 pkgs/by-name/di/discord-electron/package.nix  | 203 +++++
 pkgs/by-name/di/discord-electron/sources.json | 702 ++++++++++++++++++
 pkgs/by-name/di/discord-electron/update.py    | 157 ++++
 pkgs/by-name/di/discord-ptb/package.nix       |   6 -
 pkgs/by-name/di/discord/darwin.nix            | 146 ----
 .../di/discord/disable-breaking-updates.py    |  68 --
 pkgs/by-name/di/discord/linux.nix             | 311 --------
 pkgs/by-name/di/discord/metadata.nix          | 104 ---
 pkgs/by-name/di/discord/package.nix           | 209 ------
 pkgs/by-name/di/discord/sources.json          | 702 ------------------
 pkgs/by-name/di/discord/update.py             | 157 ----
 pkgs/by-name/eq/equicord/package.nix          |  17 +-
 pkgs/by-name/mo/moonlight/package.nix         |  17 +-
 pkgs/by-name/op/openasar/package.nix          |  17 +-
 pkgs/by-name/ve/vencord/package.nix           |  17 +-
 pkgs/top-level/all-packages.nix               |   5 +
 25 files changed, 1756 insertions(+), 1743 deletions(-)
 delete mode 100644 pkgs/by-name/di/discord-canary/package.nix
 delete mode 100644 pkgs/by-name/di/discord-development/package.nix
 create mode 100644 pkgs/by-name/di/discord-electron-canary/package.nix
 create mode 100644 pkgs/by-name/di/discord-electron-development/package.nix
 create mode 100644 pkgs/by-name/di/discord-electron-ptb/package.nix
 create mode 100644 pkgs/by-name/di/discord-electron/darwin.nix
 create mode 100644 pkgs/by-name/di/discord-electron/disable-breaking-updates.py
 create mode 100644 pkgs/by-name/di/discord-electron/linux.nix
 create mode 100644 pkgs/by-name/di/discord-electron/metadata.nix
 create mode 100644 pkgs/by-name/di/discord-electron/package.nix
 create mode 100644 pkgs/by-name/di/discord-electron/sources.json
 create mode 100755 pkgs/by-name/di/discord-electron/update.py
 delete mode 100644 pkgs/by-name/di/discord-ptb/package.nix
 delete mode 100644 pkgs/by-name/di/discord/darwin.nix
 delete mode 100644 pkgs/by-name/di/discord/disable-breaking-updates.py
 delete mode 100644 pkgs/by-name/di/discord/linux.nix
 delete mode 100644 pkgs/by-name/di/discord/metadata.nix
 delete mode 100644 pkgs/by-name/di/discord/package.nix
 delete mode 100644 pkgs/by-name/di/discord/sources.json
 delete mode 100755 pkgs/by-name/di/discord/update.py

diff --git a/pkgs/by-name/di/discord-canary/package.nix b/pkgs/by-name/di/discord-canary/package.nix
deleted file mode 100644
index 968c5990523f..000000000000
--- a/pkgs/by-name/di/discord-canary/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  discord,
-  ...
-}@args:
-
-discord.override ({ pname = "discord-canary"; } // removeAttrs args [ "discord" ])
diff --git a/pkgs/by-name/di/discord-development/package.nix b/pkgs/by-name/di/discord-development/package.nix
deleted file mode 100644
index 6d3d34251320..000000000000
--- a/pkgs/by-name/di/discord-development/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  discord,
-  ...
-}@args:
-
-discord.override ({ pname = "discord-development"; } // removeAttrs args [ "discord" ])
diff --git a/pkgs/by-name/di/discord-electron-canary/package.nix b/pkgs/by-name/di/discord-electron-canary/package.nix
new file mode 100644
index 000000000000..16b030537348
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron-canary/package.nix
@@ -0,0 +1,6 @@
+{
+  discord-electron,
+  ...
+}@args:
+
+discord-electron.override ({ pname = "discord-canary"; } // removeAttrs args [ "discord-electron" ])
diff --git a/pkgs/by-name/di/discord-electron-development/package.nix b/pkgs/by-name/di/discord-electron-development/package.nix
new file mode 100644
index 000000000000..8484782b5373
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron-development/package.nix
@@ -0,0 +1,8 @@
+{
+  discord-electron,
+  ...
+}@args:
+
+discord-electron.override (
+  { pname = "discord-development"; } // removeAttrs args [ "discord-electron" ]
+)
diff --git a/pkgs/by-name/di/discord-electron-ptb/package.nix b/pkgs/by-name/di/discord-electron-ptb/package.nix
new file mode 100644
index 000000000000..e14fdfb27b0e
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron-ptb/package.nix
@@ -0,0 +1,6 @@
+{
+  discord-electron,
+  ...
+}@args:
+
+discord-electron.override ({ pname = "discord-ptb"; } // removeAttrs args [ "discord-electron" ])
diff --git a/pkgs/by-name/di/discord-electron/darwin.nix b/pkgs/by-name/di/discord-electron/darwin.nix
new file mode 100644
index 000000000000..4bc2563984b0
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/darwin.nix
@@ -0,0 +1,146 @@
+{
+  # Package metadata
+  pname,
+  source,
+  meta,
+  binaryName,
+  desktopName,
+  passthru,
+  moduleSrcs,
+  moduleManifest,
+  # Package utilities
+  disableBreakingUpdates,
+  stageModules,
+  # Feature flags (cross-platform)
+  withOpenASAR ? false,
+  withVencord ? false,
+  withEquicord ? false,
+  withMoonlight ? false,
+  # Disabling this would normally break Discord.
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
+  disableUpdates ? true,
+  # Package arguments
+  commandLineArgs ? "",
+  # Miscellaneous
+  lib,
+  stdenv,
+  makeWrapper,
+  brotli,
+  python3,
+  writeScript,
+  fetchurl,
+  openasar,
+  vencord,
+  equicord,
+  moonlight,
+}:
+
+let
+  inherit (source) version;
+
+  src = fetchurl { inherit (source.distro) url hash; };
+
+  fixDistroSymlinks = writeScript "discord-fix-distro-symlinks.py" ''
+    #!${python3.interpreter}
+    import pathlib
+    import sys
+    import tarfile
+
+    with tarfile.open(sys.argv[1]) as tar:
+        for member in tar:
+            if not member.issym():
+                continue
+            parts = pathlib.PurePosixPath(member.name).parts[1:]
+            if not parts:
+                continue
+            path = pathlib.Path(sys.argv[2], *parts)
+            path.unlink(missing_ok=True)
+            path.symlink_to(member.linkname)
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    meta
+    passthru
+    disableBreakingUpdates
+    stageModules
+    ;
+
+  nativeBuildInputs = [
+    brotli
+    makeWrapper
+  ];
+
+  sourceRoot = ".";
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+
+    extractDistro() {
+      local src="$1"
+      local dest="$2"
+      local tarball
+      tarball=$(mktemp)
+      brotli -d < "$src" > "$tarball"
+      tar xf "$tarball" --strip-components=1 -C "$dest"
+
+      # Discord's distro tarballs store symlinks with mode 000, which makes
+      # them unreadable on Darwin. Recreate them with normal permissions.
+      ${fixDistroSymlinks} "$tarball" "$dest"
+      rm "$tarball"
+    }
+
+    extractDistro "$src" "$out/Applications"
+
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: src: ''
+        mkdir -p "$out/share/${pname}/modules/${name}"
+        extractDistro ${src} "$out/share/${pname}/modules/${name}"
+      '') moduleSrcs
+    )}
+    # The updater creates pending even when module updates are disabled
+    mkdir -p "$out/share/${pname}/modules/pending"
+    echo ${lib.escapeShellArg moduleManifest} > "$out/share/${pname}/modules/installed.json"
+
+    # wrap executable to $out/bin
+    mkdir -p $out/bin
+    makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
+      ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
+      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\"" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
+
+    runHook postInstall
+  '';
+
+  postInstall =
+    lib.strings.optionalString withOpenASAR ''
+      cp -f ${openasar} "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
+    ''
+    + lib.strings.optionalString withVencord ''
+      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
+      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
+      echo '{"name":"discord","main":"index.js"}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
+      echo 'require("${vencord}/patcher.js")' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js"
+    ''
+    + lib.strings.optionalString withEquicord ''
+      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
+      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
+      echo '{"name":"discord","main":"index.js"}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
+      echo 'require("${equicord}/desktop/patcher.js")' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js"
+    ''
+    + lib.strings.optionalString withMoonlight ''
+      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
+      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
+      echo '{"name":"discord","main":"injector.js","private": true}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
+      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/injector.js"
+    '';
+})
diff --git a/pkgs/by-name/di/discord-electron/disable-breaking-updates.py b/pkgs/by-name/di/discord-electron/disable-breaking-updates.py
new file mode 100644
index 000000000000..09f192c75b8b
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/disable-breaking-updates.py
@@ -0,0 +1,68 @@
+#!@pythonInterpreter@
+# slightly tweaked from the script created by @lionirdeadman
+# https://github.com/flathub/com.discordapp.Discord/blob/master/disable-breaking-updates.py
+"""
+Disable breaking updates which will prompt users to download a deb or tar file
+and lock them out of Discord making the program unusable.
+
+This will dramatically improve the experience :
+
+ 1) The maintainer doesn't need to be worried at all times of an update which will break Discord.
+ 2) People will not be locked out of the program while the maintainer runs to update it.
+
+"""
+
+import json
+import os
+import stat
+import sys
+from pathlib import Path
+
+config_home = os.environ.get("DISCORD_USER_DATA_DIR")
+if config_home is None:
+    config_home = {
+        "darwin": os.path.join(os.path.expanduser("~"), "Library", "Application Support"),
+        "linux": os.environ.get("XDG_CONFIG_HOME")
+        or os.path.join(os.path.expanduser("~"), ".config"),
+    }.get(sys.platform, None)
+
+if config_home is None:
+    print("[Nix] Unsupported operating system.")
+    sys.exit(1)
+
+config_dir_name = "@configDirName@".replace(" ", "") if sys.platform == "darwin" else "@configDirName@"
+
+settings_path = Path(config_home) / config_dir_name / "settings.json"
+settings_path_temp = settings_path.with_suffix(".json.tmp")
+
+if os.path.exists(settings_path):
+    with settings_path.open(encoding="utf-8") as settings_file:
+        try:
+            settings = json.load(settings_file)
+        except json.JSONDecodeError:
+            print("[Nix] settings.json is malformed, letting Discord fix itself")
+            sys.exit(0)
+else:
+    settings = {}
+
+# The module directory is pinned in the Nix store and cannot accept updates
+required_settings = {"SKIP_HOST_UPDATE": True, "SKIP_MODULE_UPDATE": True}
+
+missing_settings = {
+    key: value for key, value in required_settings.items() if settings.get(key) != value
+}
+
+if missing_settings:
+    settings.update(missing_settings)
+
+    os.makedirs(os.path.dirname(settings_path), exist_ok=True)
+
+    with settings_path_temp.open("w", encoding="utf-8") as settings_file_temp:
+        if settings_path.exists():
+            os.fchmod(settings_file_temp.fileno(), stat.S_IMODE(settings_path.stat().st_mode))
+        json.dump(settings, settings_file_temp, indent=2)
+
+    settings_path_temp.rename(settings_path)
+    print("[Nix] Disabled updates")
+else:
+    print("[Nix] Disabling updates already done")
diff --git a/pkgs/by-name/di/discord-electron/linux.nix b/pkgs/by-name/di/discord-electron/linux.nix
new file mode 100644
index 000000000000..d4489326f66f
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/linux.nix
@@ -0,0 +1,311 @@
+{
+  # Package metadata
+  pname,
+  source,
+  meta,
+  binaryName,
+  desktopName,
+  passthru,
+  moduleSrcs,
+  moduleManifest,
+  # Package utilities
+  disableBreakingUpdates,
+  stageModules,
+  # Feature flags (cross-platform)
+  withOpenASAR ? false,
+  withVencord ? false,
+  withEquicord ? false,
+  withMoonlight ? false,
+  # Disabling this would normally break Discord.
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
+  disableUpdates ? true,
+  # Feature flags (Linux exclusive)
+  withTTS ? true,
+  enableAutoscroll ? false,
+  # Package arguments
+  commandLineArgs ? "",
+  useFHSEnv ? true,
+  # Miscellaneous
+  lib,
+  stdenv,
+  makeShellWrapper,
+  gtk3,
+  brotli,
+  addDriverRunpath,
+  fetchurl,
+  makeDesktopItem,
+  autoPatchelfHook,
+  cups,
+  libdrm,
+  libuuid,
+  libxdamage,
+  libx11,
+  libxscrnsaver,
+  libxtst,
+  libxcb,
+  libxshmfence,
+  wrapGAppsHook3,
+  alsa-lib,
+  libgbm,
+  nspr,
+  nss,
+  libpulseaudio,
+  jq,
+  libcxx,
+  systemdLibs,
+  atk,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  libglvnd,
+  libnotify,
+  libxcomposite,
+  libva,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxkbcommon,
+  pango,
+  pciutils,
+  pipewire,
+  libappindicator,
+  libdbusmenu,
+  wayland,
+  speechd-minimal,
+  openasar,
+  vencord,
+  equicord,
+  moonlight,
+}@args:
+
+let
+  inherit (source) version;
+
+  src = fetchurl { inherit (source.distro) url hash; };
+
+  targetPkgs =
+    pkgs:
+    (lib.attrValues {
+      inherit (pkgs)
+        libcxx
+        systemdLibs
+        libpulseaudio
+        libdrm
+        libgbm
+        alsa-lib
+        atk
+        at-spi2-atk
+        at-spi2-core
+        cairo
+        cups
+        dbus
+        expat
+        fontconfig
+        freetype
+        gdk-pixbuf
+        glib
+        gtk3
+        libglvnd
+        libnotify
+        libx11
+        libxcomposite
+        libuuid
+        libva
+        libxcursor
+        libxdamage
+        libxext
+        libxfixes
+        libxi
+        libxrandr
+        libxrender
+        libxtst
+        nspr
+        libxcb
+        libxkbcommon
+        pango
+        pciutils
+        pipewire
+        libxscrnsaver
+        libappindicator
+        libdbusmenu
+        wayland
+        ;
+
+      cc = lib.getLib pkgs.stdenv.cc.cc;
+    })
+    ++ lib.optionals withTTS [ pkgs.speechd-minimal ]
+    # nss is intentionally NOT in libPath: it would leak via LD_LIBRARY_PATH
+    # to xdg-open and break Firefox children when versions diverge (#514859,
+    # PR #186603)
+    ++ lib.optionals useFHSEnv [ pkgs.nss ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    version
+    src
+    meta
+    disableBreakingUpdates
+    stageModules
+    ;
+
+  pname = if useFHSEnv then "${pname}-unwrapped" else pname;
+
+  libPath = if useFHSEnv then null else lib.makeLibraryPath (targetPkgs args);
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    brotli
+    jq
+  ]
+  ++ lib.optionals (!useFHSEnv) [
+    autoPatchelfHook
+    cups
+    libdrm
+    libuuid
+    libxdamage
+    libx11
+    libxscrnsaver
+    libxtst
+    libxcb
+    libxshmfence
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.optionals (!useFHSEnv) [
+    alsa-lib
+    libgbm
+    nspr
+    nss
+    # The distro layout ships prebuilt `.node` modules:
+    # discord_dispatch is linked against openssl 1.1, discord_voice against libpulseaudio.
+    # Ignore the missing dependency on insecure openssl_1_1: discord_dispatch is
+    # effectively unused in practice.
+    libpulseaudio
+  ];
+
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  dontPatchELF = useFHSEnv;
+  dontStrip = useFHSEnv;
+
+  autoPatchelfIgnoreMissingDeps = lib.optionals (!useFHSEnv) [
+    "libssl.so.1.1"
+    "libcrypto.so.1.1"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt/${binaryName},share/icons/hicolor/256x256/apps}
+
+    # The host distro is a brotli-compressed tar with all files under a `files/`
+    # prefix (the channel binary, libffmpeg.so, resources/, etc). Module distros
+    # follow the same format with module contents under `files/`
+    brotli -d < $src | tar xf - --strip-components=1 -C $out/opt/${binaryName}
+    chmod +x $out/opt/${binaryName}/${binaryName}
+
+    # The module directory layout must match what Discord's node runtime
+    # expects: modules/<name>/ (the moduleUpdater extracts zips into
+    # path.join(moduleInstallPath, moduleName) see processUnzipQueue)
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: src: ''
+        mkdir -p $out/opt/${binaryName}/modules/${name}
+        brotli -d < ${src} | tar xf - --strip-components=1 -C $out/opt/${binaryName}/modules/${name}
+      '') moduleSrcs
+    )}
+    echo ${lib.escapeShellArg moduleManifest} > $out/opt/${binaryName}/modules/installed.json
+
+    # The updater creates pending even when module updates are disabled
+    mkdir -p $out/opt/${binaryName}/modules/{pending,discord_krisp/KMS/logs}
+
+    # Chromium 148 multiplies Plasma's GTK DPI scale by the native Wayland surface
+    # scale, which makes the UI too large. See #551645
+    wrapProgramShell $out/opt/${binaryName}/${binaryName} \
+        "''${gappsWrapperArgs[@]}" \
+        --run 'case ":''${XDG_CURRENT_DESKTOP:-}:" in *:KDE:*) discordKdeWayland=1 ;; *) unset discordKdeWayland ;; esac' \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags "\''${WAYLAND_DISPLAY:+\''${discordKdeWayland:+--force-device-scale-factor=1}}" \
+        ${lib.strings.optionalString withTTS ''
+          --run 'if [[ "''${NIXOS_SPEECH:-default}" != "False" ]]; then NIXOS_SPEECH=True; else unset NIXOS_SPEECH; fi' \
+          --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
+        ''} \
+        ${lib.strings.optionalString enableAutoscroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+        --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \
+        ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
+        --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d" \
+        --run '[ -t 1 ] || exec > /dev/null 2>&1' \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
+
+    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
+    # Without || true the install would fail on case-insensitive filesystems
+    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
+
+    ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+
+    ln -s "$desktopItem/share/applications" $out/share/
+
+    runHook postInstall
+  '';
+
+  postInstall =
+    lib.strings.optionalString disableUpdates ''
+      for app in $out/opt/*/; do
+        jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
+          "$app/resources/build_info.json" > build_info.json
+        install -m444 build_info.json "$app/resources/build_info.json"
+      done
+    ''
+    + lib.strings.optionalString withOpenASAR ''
+      cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
+    ''
+    + lib.strings.optionalString withVencord ''
+      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+      mkdir $out/opt/${binaryName}/resources/app.asar
+      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
+      echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
+    ''
+    + lib.strings.optionalString withEquicord ''
+      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+      mkdir $out/opt/${binaryName}/resources/app.asar
+      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
+      echo 'require("${equicord}/desktop/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
+    ''
+    + lib.strings.optionalString withMoonlight ''
+      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+      mkdir $out/opt/${binaryName}/resources/app
+      echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
+      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
+    '';
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = "${binaryName} --url -- %u";
+    icon = pname;
+    inherit desktopName;
+    comment = meta.description;
+    genericName = "Instant Messenger";
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+    mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = "discord";
+  };
+
+  passthru = passthru // {
+    inherit targetPkgs;
+  };
+})
diff --git a/pkgs/by-name/di/discord-electron/metadata.nix b/pkgs/by-name/di/discord-electron/metadata.nix
new file mode 100644
index 000000000000..bd81e5912c54
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/metadata.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  discord-electron,
+  discord-electron-ptb,
+  discord-electron-canary,
+  discord-electron-development,
+}:
+let
+  variants = rec {
+    x86_64-linux = {
+      discord = rec {
+        branch = "stable";
+        binaryName = desktopName;
+        desktopName = "Discord";
+        self = discord-electron;
+      };
+      discord-ptb = {
+        branch = "ptb";
+        binaryName = "DiscordPTB";
+        desktopName = "Discord PTB";
+        self = discord-electron-ptb;
+      };
+      discord-canary = {
+        branch = "canary";
+        binaryName = "DiscordCanary";
+        desktopName = "Discord Canary";
+        self = discord-electron-canary;
+      };
+      discord-development = {
+        branch = "development";
+        binaryName = "DiscordDevelopment";
+        desktopName = "Discord Development";
+        self = discord-electron-development;
+      };
+    };
+    aarch64-darwin = {
+      discord = rec {
+        branch = "stable";
+        binaryName = desktopName;
+        desktopName = "Discord";
+        self = discord-electron;
+      };
+      discord-ptb = rec {
+        branch = "ptb";
+        binaryName = desktopName;
+        desktopName = "Discord PTB";
+        self = discord-electron-ptb;
+      };
+      discord-canary = rec {
+        branch = "canary";
+        binaryName = desktopName;
+        desktopName = "Discord Canary";
+        self = discord-electron-canary;
+      };
+      discord-development = rec {
+        branch = "development";
+        binaryName = desktopName;
+        desktopName = "Discord Development";
+        self = discord-electron-development;
+      };
+    };
+
+    default = x86_64-linux; # Used for unsupported platforms, so we can return *something* there.
+  };
+
+  meta = {
+    description = "All-in-one cross-platform voice and text chat for gamers";
+    downloadPage = "https://discordapp.com/download";
+    homepage = "https://discordapp.com/";
+    license = lib.licenses.unfree;
+    mainProgram = "discord";
+    maintainers = with lib.maintainers; [
+      artturin
+      _4evy
+      infinidoge
+      jopejoe1
+      Scrumplex
+      sophiebsw
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+
+  sources = lib.importJSON ./sources.json;
+in
+lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ] (
+  pname:
+  let
+    args = (variants.${stdenv.hostPlatform.system} or variants.default).${pname};
+    platformName = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
+    source = sources."${platformName}-${args.branch}";
+  in
+  args
+  // {
+    inherit source;
+    meta = meta // {
+      mainProgram = args.binaryName;
+    };
+  }
+)
diff --git a/pkgs/by-name/di/discord-electron/package.nix b/pkgs/by-name/di/discord-electron/package.nix
new file mode 100644
index 000000000000..5c429e08d260
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/package.nix
@@ -0,0 +1,203 @@
+{
+  # Keep the existing package names for unfree predicates and desktop IDs
+  pname ? "discord",
+  source ? (callPackage ./metadata.nix { }).${pname}.source,
+  # Feature flags (cross-platform)
+  withOpenASAR ? false,
+  withVencord ? false,
+  withEquicord ? false,
+  withMoonlight ? false,
+  # Disabling this would normally break Discord.
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
+  disableUpdates ? true,
+  # Feature flags (Linux exclusive)
+  withTTS ? true,
+  enableAutoscroll ? false,
+  # If true, the resulting derivation will be made using buildFHSEnv to wrap the inner
+  # Discord package. If false, the unwrappedDiscord package will be returned directly.
+  # Setting this value to false is not recommended, as Krisp will refuse to load due
+  # to the Discord binary being patched.
+  useFHSEnv ? stdenv.hostPlatform.isLinux,
+  # Package arguments
+  commandLineArgs ? "",
+  unwrappedDiscord ? null,
+  # Miscellaneous
+  lib,
+  stdenv,
+  buildFHSEnv,
+  writeShellScript,
+  runCommand,
+  callPackage,
+  fetchurl,
+  python3,
+  # Discord mods
+  openasar,
+  vencord,
+  equicord,
+  moonlight,
+}@args:
+
+let
+  inherit (stdenv.hostPlatform) isLinux;
+
+  metadata = (callPackage ./metadata.nix { }).${pname};
+  inherit (metadata) meta binaryName self;
+
+  pkgArgs = removeAttrs (args // metadata // { inherit source; }) [
+    "branch"
+    "self"
+    "unwrappedDiscord"
+    "buildFHSEnv"
+    "writeShellScript"
+    "runCommand"
+    "callPackage"
+    "python3"
+  ];
+
+  discordMods = [
+    withVencord
+    withEquicord
+    withMoonlight
+  ];
+  enabledDiscordModsCount = builtins.length (lib.filter (x: x) discordMods);
+
+  inherit (source) version;
+
+  moduleSrcs = lib.mapAttrs (_: mod: fetchurl { inherit (mod) url hash; }) source.modules;
+
+  moduleVersions = lib.mapAttrs (_: mod: mod.version) source.modules;
+
+  moduleManifest = builtins.toJSON (
+    lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions
+  );
+
+  configDir =
+    if isLinux then
+      "\${DISCORD_USER_DATA_DIR-\${XDG_CONFIG_HOME:-$HOME/.config}}/${lib.toLower binaryName}"
+    else
+      let
+        configDirName = lib.replaceStrings [ " " ] [ "" ] (lib.toLower binaryName);
+      in
+      "\${DISCORD_USER_DATA_DIR-$HOME/Library/Application Support}/${configDirName}";
+
+  # Link the whole directory so Discord's native module boundary check sees
+  # the same real path for the module root and the modules it contains
+  # See https://github.com/NixOS/nixpkgs/issues/580512
+  stageModules = writeShellScript "discord-stage-modules" ''
+    store_modules="$1"
+    modules_dir="${configDir}/${version}/modules"
+    rm -rf "$modules_dir"
+    mkdir -p "$(dirname "$modules_dir")"
+    ln -s "$store_modules" "$modules_dir"
+  '';
+
+  disableBreakingUpdates =
+    runCommand "disable-breaking-updates.py"
+      {
+        pythonInterpreter = python3.interpreter;
+        configDirName = lib.toLower binaryName;
+        meta.mainProgram = "disable-breaking-updates.py";
+      }
+      ''
+        mkdir -p $out/bin
+        cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
+        substituteAllInPlace $out/bin/disable-breaking-updates.py
+        chmod +x $out/bin/disable-breaking-updates.py
+      '';
+
+  # Remove arguments not supported by the Darwin package.
+  platformPkgArgs =
+    if isLinux then
+      pkgArgs
+    else
+      removeAttrs pkgArgs [
+        "withTTS"
+        "enableAutoscroll"
+        "useFHSEnv"
+      ];
+  finalUnwrapped =
+    if unwrappedDiscord != null then
+      unwrappedDiscord
+    else
+      callPackage (if isLinux then ./linux.nix else ./darwin.nix) (
+        platformPkgArgs
+        // {
+          inherit
+            pname
+            passthru
+            disableBreakingUpdates
+            stageModules
+            moduleSrcs
+            moduleManifest
+            ;
+        }
+      );
+
+  passthru = {
+    # make it possible to run disableBreakingUpdates and stageModules standalone
+    inherit disableBreakingUpdates stageModules;
+    # Exposed so reviewers can inspect which distro modules are pinned
+    inherit source moduleVersions;
+    updateScript = {
+      command = ./update.py;
+      supportedFeatures = [ "commit" ];
+    };
+
+    unwrappedDiscord = finalUnwrapped;
+
+    tests = {
+      withVencord = self.override {
+        withVencord = true;
+      };
+      withEquicord = self.override {
+        withEquicord = true;
+      };
+      withMoonlight = self.override {
+        withMoonlight = true;
+      };
+      withOpenASAR = self.override {
+        withOpenASAR = true;
+      };
+      noFHSEnv = self.override {
+        useFHSEnv = false;
+      };
+    };
+  };
+
+in
+assert lib.assertMsg (
+  enabledDiscordModsCount <= 1
+) "discord: Only one of Vencord, Equicord, or Moonlight can be enabled at the same time";
+if useFHSEnv then
+  assert lib.assertMsg isLinux "discord: buildFHSEnv is only available on Linux";
+  buildFHSEnv {
+    inherit
+      source
+      pname
+      meta
+      version
+      passthru
+      stageModules
+      disableBreakingUpdates
+      ;
+
+    inherit (finalUnwrapped.passthru) targetPkgs;
+
+    src = fetchurl { inherit (source.distro) url hash; };
+
+    extraInstallCommands = ''
+      ln -s ${finalUnwrapped}/share $out/share
+
+      # Without || true the install would fail on case-insensitive filesystems
+      ln -s $out/bin/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
+    '';
+
+    executableName = binaryName;
+
+    runScript = "${finalUnwrapped}/bin/${binaryName}";
+  }
+else
+  finalUnwrapped.overrideAttrs (oldAttrs: {
+    passthru = (oldAttrs.passthru or { }) // passthru;
+  })
diff --git a/pkgs/by-name/di/discord-electron/sources.json b/pkgs/by-name/di/discord-electron/sources.json
new file mode 100644
index 000000000000..f42468d64e9d
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/sources.json
@@ -0,0 +1,702 @@
+{
+  "linux-canary": {
+    "distro": {
+      "hash": "sha256-3ZPca4g2wZRks4rAZGc/NS4QqjLDQGKTRyxXtGWcs4Y=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-tLYupZYmSQ2B94XyZGQnQ/uxoCEQVo4oJGuTxikZdH4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_desktop_core/4/full.distro",
+        "version": 4
+      },
+      "discord_dispatch": {
+        "hash": "sha256-l8MjEBW+jYV0nnmgrsp9r59AwvYGnBzyfS+pKGQjFuI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-550pSZmHB+D56Qwax4cKMRcQX8lQ6K80883F+D7Hx18=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-IWDRVdU6ihy9WllOLQoBcAHz958x+lYMkFE4zoc2ERA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-C6Qh7VJcpF4suCLv3+nVy6FXYVIgw1WD9YsspyO2flo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-/Kzz+qxJKbw68VVrROkk9JjjaO0JOH6+/PD61MjkyoM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-92dBYHGrMhLM5Tzt4BguTzh1IGrH0vnWyPS/3TDk53A=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-4uNxDiOnVWnADGw1Iz9bPcXuX9Sx5IWBpxNzndvHOWs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-lS+3o2mWur4DBSl4HII/+xNGQ/3fars+fQP3Tjqcy84=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-yu6joEY97DrN9xtem788/O8hh4khK7yJCrjSWQd2hjo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-AhumrHWVszq6t2NSvwBkkeG/5hMFV7zpMnlHFLa6zag=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_utils/7/full.distro",
+        "version": 7
+      },
+      "discord_voice": {
+        "hash": "sha256-D66a4ONqX/dQ9bJP9kshYbubL4GoWJm6v1miKj9QCME=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-cUhTNs/xcsfLcpsENavUnMljFqgWe2WLpR5sZb1l8EY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.2600"
+  },
+  "linux-development": {
+    "distro": {
+      "hash": "sha256-BW6T778jsMugZpuHCO7ThaBBRg9LfGeYEQEjNGRUje8=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-Iaa5rd/fobfMlnVh1OrZuogN1EHk1io3Gxs2Maz4o1g=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-3791UnQcG0ZI1KC+tukshxSnJK27pdSzITzoMAxQiJs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-UBEscWUY9mYwXZeapQMSHBCMqpBhXw3ppA3MePCAX4Y=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-82WuPSbbENn9wV3Kj9jgzbcI+DU0GAFH83+oqJe9Fhg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-MFYKBtY3T51CydwoXptKVRQRWgiPD3xC57oWkDoFVtU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-liGk9a7fXCRIXVzIYgwBRQJ0OaC6RcnYj4Y/ihAT1ns=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-jcHsEX+Uo1SfAPmqVquSuHZ/FgGge47TitANV7opOd4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-f45nRajRgdYArJi8Ky6DNDnKRslUqOUFsVoIozK67Rk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-xJHgQqptRX/z+KSYDpfnz3/SWt13cn825d50P1LdXRY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-8iVGitbdybR7tGrRj/Ud7ZXUfvAgGlHtJHwws8prTpU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-s1eqGuB4nRIjbyS/KRZ7Cv/x3DqKlVh54hZtkOVBvzM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-POtkvhkYy354VdkqDggvoiRByRuEfQbv7V2OMNBhUQA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-3X/zNd7+qVh9ZKo+MhYQXS/ITy3ZzHZEe69v05laQ3Q=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.1049"
+  },
+  "linux-ptb": {
+    "distro": {
+      "hash": "sha256-htbqb8F22BpZpKJg4i07++mXD3wao6uoE7xMY4ooCtA=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-m9pav4g/PVCWsXDDBrIlXrG2Kb2HzZ0PkdgbwdvRM30=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-y5aKNUxGWVN1vCrsFMmmRqK1QNAmG4qG8PClozvJf68=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-5DJ/vs2SC90ySh20Z+GL0t3jJbQAaB5CmAkHQOldSlk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.237"
+  },
+  "linux-stable": {
+    "distro": {
+      "hash": "sha256-gDRxPuHigKG9K+8famQC8VyN9VunMSvd/l6eAkI4HvA=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-E7IDAhllVoiuxY7UNVPilpzwVHNcbY3xmFaJIP5P3xY=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-aUSw53kBHXv5QHUlKrYzaqLseIrrnYjWdQU/6bBdEsI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-b32xHMPcgF0142X9K51Tn+8l0fGOrmNxcSAXM93VA6w=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.177"
+  },
+  "osx-canary": {
+    "distro": {
+      "hash": "sha256-KhFZTAC1a50fkfygJ9eT3qrdoHgwCDrnd2NFu85iBPk=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-RuHahYynw7KqFZoCvGg3RqF6o2murD0lH94fBm6/E3o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_desktop_core/4/full.distro",
+        "version": 4
+      },
+      "discord_dispatch": {
+        "hash": "sha256-ZnMOK1W1N2fKHBoLz0kU+DDAH8JgrNUjhbyfn9qdOQo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-oTPxPNM2NndikGUjDIsSgi6Fylfkwby99rl3VWUcFtI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-H3GaArRXNQ+78KSNNep57i0BQ4eleBGdUkRopiy9lng=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-gxLkf8uuEF/NzNMGBKq3SP//2UW7IzTUu6oUUSIprfA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-u77YzCOkogLgiPp/xsrzZiCrt1E/z8Pmy3pNXc/egkg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-+yymNLk6VCC6oUfXi6prNoSd/lmOcEKZBgmVdBZI45w=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-WyRdpJvTGzX7OBmVpWe2rrJbQOEcN2bL/62Qc4WgZls=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-okt/iBQ6ciZmd/eQUJtqYg6ATBIyPITajaEvE1l283c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-MJt9mvEfxNkMIqtgCmlZM4+8f9c+xh65/F383mpzBmI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-whQWrkkimCC06dVSbmGpBfeqDBm7YlDlvOUrJlyGiQo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-KwbYklhBeBVfIhD/ppGKH62yTC6YYfLa2EcaTK9sgKw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-680HczMSUemN9a2P/E73ynHEGytwsqUeXXbjcpVLe84=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_utils/7/full.distro",
+        "version": 7
+      },
+      "discord_voice": {
+        "hash": "sha256-SImZ7iUQ4RQylWl4MXtZwjvIMzA8E3z40d2TI3VS9wo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-4O77yHW7mViksgqOc8HM6iIyDA3dqJ2NpdDv54V+NOQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-gZQHgXZU2gxjfEnCkiLcOKezNj0F48FmhAlYh9oFtLM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.1681"
+  },
+  "osx-development": {
+    "distro": {
+      "hash": "sha256-UJ7WyMJfPEGiHcoO6TQIDhE2YSXJV60Bl0t9K3/LYaQ=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-G5hTMmnjmh/xXFpJ1MlM4xSk5Hj8j8yrfc+JNjGLldU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-pLkSlaYQGcFu+vonYf3AgKptNZ6cSGDIZ3iewne+V+s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-ukFFQbh8aEgmbYPSOHeI4zMHGPxm8+44Vq3+16renxQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-KuZqVAYktSVIGL+mV33K3Y8qzBmrGjZG45Kz863DCKE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-NZaDF8RKFpKUsYZG0OZE3KTdjRIh1FEospHvxym77PQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-HnHhsgevWv6GJfDgamehfqW6WaJriLBkxBPJa+TR93s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-IG9W94IWAm5x6RqUGyZyXA+1le0YskT3iDii4NT1AVQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-IbrCy99KHnx4lVGx6qo5ATsKCBDO01r6wPLRARZADUk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-lmNFWmpf1mtb0vhsELtrd6h/wXWP6zhLp2PwGlxD4Yk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-pi6NHKBc2gvNqJ0cEWZ5Uk+W0XW+l/EyFF4VlmUVWLo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-bSeC1zeAKeJBSYakohjHlxwUN04VGWpvdkb22Y/nf5U=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-EZ18fhFDWHs5L3Gsju7OisyuCQMnzAlOhAbhnjqdFJw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-l9b5GYMGKQB/oXixPp6Zewzgk6UDyhOKQZS6iJujszM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-OpZ32XKtpAUKT+IDRnGPh+NxrqiQPz3M1OATjyNwd2w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-8cOobdN334hujrhpt3no8FzqQW9fZSn4wXcEsF/EbRo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-SLGQ8f0+IHQwS7RuO57+X+Y57QPE+8BfAr9KLCWYnjc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.1069"
+  },
+  "osx-ptb": {
+    "distro": {
+      "hash": "sha256-txFB0H489va3EPAkfxGGX3pARveMoeAL0ztgt6GNI7s=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-Un5ZVwXIf7or7GdCp+eVK3PP0OEooOU/iLR8cObuX5Y=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-8g0BVnkz3B16bBE9g5wB1tx1YKbuuSL/ayRWlBlUgv0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-8/nYDgR1wplpQtOU0tQNWTDV5y3GB0D/UG9abR7+WFs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-d7/y/nfdBo7du5rnk7Irvg7+xmenEgFZ0aXfGawNG6o=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-1v9htoP7L+mStueO+I+7oOZ4IatBjFQXqxgMpQvQNus=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-S8Rwcm9NFP2dnQM/WJof89pG/RDIiQ0DUEQb7gVwoWg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-42duyXg6G/m0jd7ICtFGl1s+AmDlgH/56JAb1yACzLc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-dQUy4YrjjMdPxvGu4A/Q8XZknD/I0txu94/EVpI9CYQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-34fuia0Z1TDQM8FbpITXYDhuBm7S7vL1epQn4CA3/YM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-tqhsARwPEOdEY+tMG2WSooUMAZGMuluWWh6yQVSFWIQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-xWdhckQr2U9n2O8GBstmzQaUL1J48MyBthatBibFvoc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-EgeutWTgzJhTmWkLpMwKYFNI2mgD59BjUHKgd//5JJE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-4GjvkhWOlbIQdT8NzLnwJCLeP09igsxLDVEaxhTnBeA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-FX3UTJ1P1IIIIoDdH/GpT9FHuJn1c+WvbCuTR3HjgQo=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-JWasr9NLaZOEyAJoe+fZ53RPMzcgvY7Vh2wR40QPCTc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.280"
+  },
+  "osx-stable": {
+    "distro": {
+      "hash": "sha256-PgHMUz+T3cEyJ1dYde0swdvIzyFfUJEqM+53IAG8GmQ=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-mFVdMdv2Y5HI6Rg04Gs8PhYebQbWWku69FNhmYw7eRs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-HfS5U9ebu+BxzmzuGRFVKScHul+FWIHOeCDKAPxnqb8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-h51c/rfOrjNvuI+ODkWVBEXEDHm2n0xQyOhx4+vYnLc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-ccgtzWoKdMl6yj8oITUamv0o47TsBuiA/GwoR7t5VgY=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-Bn6Uovzfc5ho6rZkLzmpDNJyDUSv9eE9W2sRPkaOLPU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-i9bHChAEf3JzS2zzYlDGPWsRiA2di/VmnKBquQCb1UQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-iBs2SkjVTp92qw3anGUt16g4b9L58/PhCE5wAZ+raWg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-KKOfScZHJcu3uu7DiwoiaTVtmiCNvf3BZx8zdfDAMSA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-nUfHxPdSZWORfkHv9X/YC6l2y+I1Q2WRk2hjupKW9eQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-MNpBG4uV0LofJYq/x27sLY0GKo00kayPnswRiLnoK9o=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-/CbXhqEjb3sQouGwwP8KwVCT2tUxcBa42p7Fe5/Ie5U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-cntmApivc0ip7HNdLZSFKzCoT8paPcokSzFWE6exaDc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-zqtGaHYbVAMvcdF8gTzR0bFFd3/WJQiuDo29YJjL8GM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-qes2KopvJC5gZqvBv6WfE89AAWPjZgEMdgw2knh7Hj0=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-VzKrvTkIkPlb7o1odUijYacaFt+CLZ16fJsRgRm5828=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.429"
+  }
+}
diff --git a/pkgs/by-name/di/discord-electron/update.py b/pkgs/by-name/di/discord-electron/update.py
new file mode 100755
index 000000000000..423165e11024
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/update.py
@@ -0,0 +1,157 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3
+
+from dataclasses import asdict, dataclass, field
+from enum import StrEnum
+from typing import List
+import base64
+import json
+import urllib.request
+import os.path
+
+
+class Platform(StrEnum):
+    LINUX = "linux"
+    MACOS = "osx"
+
+
+class Branch(StrEnum):
+    STABLE = "stable"
+    PTB = "ptb"
+    CANARY = "canary"
+    DEVELOPMENT = "development"
+
+
+class Kind(StrEnum):
+    # Brotli-compressed host + module distros from the distributions API
+    DISTRO = "distro"
+
+
+@dataclass(frozen=True)
+class Variant:
+    platform: Platform
+    branch: Branch
+    kind: Kind
+
+
+# The distributions API rejects requests that don't send a Discord-Updater
+# User-Agent, so we can't identify ourselves as Nixpkgs here
+DISTRO_USER_AGENT = "Discord-Updater/1"
+
+
+def serialize_variant(variant: Variant) -> str:
+    return f"{variant.platform}-{variant.branch}"
+
+
+def distro_manifest_url_for_variant(variant: Variant) -> str:
+    return f"https://updates.discord.com/distributions/app/manifests/latest?channel={variant.branch.value}&platform={variant.platform.value}&arch=x64"
+
+
+@dataclass
+class DistroRef:
+    url: str
+    hash: str
+
+
+@dataclass
+class DistroModule:
+    version: int
+    url: str
+    hash: str
+
+
+@dataclass
+class DistroSource:
+    version: str
+    distro: DistroRef
+    modules: dict[str, DistroModule] = field(default_factory=dict)
+    kind: Kind = Kind.DISTRO
+
+
+def fetch_distro_manifest(variant: Variant) -> dict:
+    url = distro_manifest_url_for_variant(variant)
+    req = urllib.request.Request(url, headers={"User-Agent": DISTRO_USER_AGENT})
+    with urllib.request.urlopen(req) as response:
+        return json.loads(response.read())
+
+
+def version_triple_to_str(triple: list) -> str:
+    return ".".join(str(x) for x in triple)
+
+
+def sri_from_sha256_hex(hex_hash: str) -> str:
+    return "sha256-" + base64.b64encode(bytes.fromhex(hex_hash)).decode("utf-8")
+
+
+def fetch_distro_source(variant: Variant) -> DistroSource:
+    manifest = fetch_distro_manifest(variant)
+
+    distro_url = manifest["full"]["url"]
+    modules = {
+        name: DistroModule(
+            version=mod["full"]["module_version"],
+            url=mod["full"]["url"],
+            hash=sri_from_sha256_hex(mod["full"]["package_sha256"]),
+        )
+        for name, mod in manifest["modules"].items()
+    }
+
+    return DistroSource(
+        version=version_triple_to_str(manifest["full"]["host_version"]),
+        distro=DistroRef(
+            url=distro_url,
+            hash=sri_from_sha256_hex(manifest["full"]["package_sha256"]),
+        ),
+        modules=modules,
+    )
+
+
+def main():
+    variants: List[Variant] = [
+        Variant(Platform.LINUX, Branch.STABLE, Kind.DISTRO),
+        Variant(Platform.LINUX, Branch.PTB, Kind.DISTRO),
+        Variant(Platform.LINUX, Branch.CANARY, Kind.DISTRO),
+        Variant(Platform.LINUX, Branch.DEVELOPMENT, Kind.DISTRO),
+        Variant(Platform.MACOS, Branch.STABLE, Kind.DISTRO),
+        Variant(Platform.MACOS, Branch.PTB, Kind.DISTRO),
+        Variant(Platform.MACOS, Branch.CANARY, Kind.DISTRO),
+        Variant(Platform.MACOS, Branch.DEVELOPMENT, Kind.DISTRO),
+    ]
+
+    sources = {}
+
+    for v in variants:
+        sources[serialize_variant(v)] = asdict(fetch_distro_source(v))
+
+    sources_path = os.path.join(os.path.dirname(__file__), "sources.json")
+
+    with open(sources_path , 'r') as file:
+        old_versions = json.load(file)
+
+    with open(sources_path , "w") as f:
+        json.dump(sources, f, indent=2, sort_keys=True)
+        f.write("\n")
+
+    commitInfo = [{
+        "attrPath": "discord-electron",
+        "oldVersion": old_versions["linux-stable"]["version"],
+        "newVersion": sources["linux-stable"]["version"],
+        "files": [ sources_path ],
+        "commitMessage": "discord-electron: update various",
+        "commitBody": (
+            f"discord-electron-canary: {old_versions["linux-canary"]["version"]} -> {sources["linux-canary"]["version"]}\n"
+            f"discord-electron-development: {old_versions["linux-development"]["version"]} -> {sources["linux-development"]["version"]}\n"
+            f"discord-electron-ptb: {old_versions["linux-ptb"]["version"]} -> {sources["linux-ptb"]["version"]}\n"
+            f"discord-electron: {old_versions["linux-stable"]["version"]} -> {sources["linux-stable"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-electron-canary: {old_versions["osx-canary"]["version"]} -> {sources["osx-canary"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-electron-development: {old_versions["osx-development"]["version"]} -> {sources["osx-development"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-electron-ptb: {old_versions["osx-ptb"]["version"]} -> {sources["osx-ptb"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-electron: {old_versions["osx-stable"]["version"]} -> {sources["osx-stable"]["version"]}\n"
+        )
+    }]
+
+    print(json.dumps(commitInfo))
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/di/discord-ptb/package.nix b/pkgs/by-name/di/discord-ptb/package.nix
deleted file mode 100644
index 52785ef6fc54..000000000000
--- a/pkgs/by-name/di/discord-ptb/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  discord,
-  ...
-}@args:
-
-discord.override ({ pname = "discord-ptb"; } // removeAttrs args [ "discord" ])
diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
deleted file mode 100644
index 4bc2563984b0..000000000000
--- a/pkgs/by-name/di/discord/darwin.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  # Package metadata
-  pname,
-  source,
-  meta,
-  binaryName,
-  desktopName,
-  passthru,
-  moduleSrcs,
-  moduleManifest,
-  # Package utilities
-  disableBreakingUpdates,
-  stageModules,
-  # Feature flags (cross-platform)
-  withOpenASAR ? false,
-  withVencord ? false,
-  withEquicord ? false,
-  withMoonlight ? false,
-  # Disabling this would normally break Discord.
-  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
-  # enabled via other means, such as a declaratively linked settings.json
-  disableUpdates ? true,
-  # Package arguments
-  commandLineArgs ? "",
-  # Miscellaneous
-  lib,
-  stdenv,
-  makeWrapper,
-  brotli,
-  python3,
-  writeScript,
-  fetchurl,
-  openasar,
-  vencord,
-  equicord,
-  moonlight,
-}:
-
-let
-  inherit (source) version;
-
-  src = fetchurl { inherit (source.distro) url hash; };
-
-  fixDistroSymlinks = writeScript "discord-fix-distro-symlinks.py" ''
-    #!${python3.interpreter}
-    import pathlib
-    import sys
-    import tarfile
-
-    with tarfile.open(sys.argv[1]) as tar:
-        for member in tar:
-            if not member.issym():
-                continue
-            parts = pathlib.PurePosixPath(member.name).parts[1:]
-            if not parts:
-                continue
-            path = pathlib.Path(sys.argv[2], *parts)
-            path.unlink(missing_ok=True)
-            path.symlink_to(member.linkname)
-  '';
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    meta
-    passthru
-    disableBreakingUpdates
-    stageModules
-    ;
-
-  nativeBuildInputs = [
-    brotli
-    makeWrapper
-  ];
-
-  sourceRoot = ".";
-
-  dontUnpack = true;
-  dontStrip = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-
-    extractDistro() {
-      local src="$1"
-      local dest="$2"
-      local tarball
-      tarball=$(mktemp)
-      brotli -d < "$src" > "$tarball"
-      tar xf "$tarball" --strip-components=1 -C "$dest"
-
-      # Discord's distro tarballs store symlinks with mode 000, which makes
-      # them unreadable on Darwin. Recreate them with normal permissions.
-      ${fixDistroSymlinks} "$tarball" "$dest"
-      rm "$tarball"
-    }
-
-    extractDistro "$src" "$out/Applications"
-
-    ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: src: ''
-        mkdir -p "$out/share/${pname}/modules/${name}"
-        extractDistro ${src} "$out/share/${pname}/modules/${name}"
-      '') moduleSrcs
-    )}
-    # The updater creates pending even when module updates are disabled
-    mkdir -p "$out/share/${pname}/modules/pending"
-    echo ${lib.escapeShellArg moduleManifest} > "$out/share/${pname}/modules/installed.json"
-
-    # wrap executable to $out/bin
-    mkdir -p $out/bin
-    makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
-      ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
-      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\"" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
-
-    runHook postInstall
-  '';
-
-  postInstall =
-    lib.strings.optionalString withOpenASAR ''
-      cp -f ${openasar} "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
-    ''
-    + lib.strings.optionalString withVencord ''
-      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
-      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
-      echo '{"name":"discord","main":"index.js"}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
-      echo 'require("${vencord}/patcher.js")' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js"
-    ''
-    + lib.strings.optionalString withEquicord ''
-      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
-      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
-      echo '{"name":"discord","main":"index.js"}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
-      echo 'require("${equicord}/desktop/patcher.js")' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js"
-    ''
-    + lib.strings.optionalString withMoonlight ''
-      mv "$out/Applications/${desktopName}.app/Contents/Resources/app.asar" "$out/Applications/${desktopName}.app/Contents/Resources/_app.asar"
-      mkdir "$out/Applications/${desktopName}.app/Contents/Resources/app.asar"
-      echo '{"name":"discord","main":"injector.js","private": true}' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json"
-      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > "$out/Applications/${desktopName}.app/Contents/Resources/app.asar/injector.js"
-    '';
-})
diff --git a/pkgs/by-name/di/discord/disable-breaking-updates.py b/pkgs/by-name/di/discord/disable-breaking-updates.py
deleted file mode 100644
index 09f192c75b8b..000000000000
--- a/pkgs/by-name/di/discord/disable-breaking-updates.py
+++ /dev/null
@@ -1,68 +0,0 @@
-#!@pythonInterpreter@
-# slightly tweaked from the script created by @lionirdeadman
-# https://github.com/flathub/com.discordapp.Discord/blob/master/disable-breaking-updates.py
-"""
-Disable breaking updates which will prompt users to download a deb or tar file
-and lock them out of Discord making the program unusable.
-
-This will dramatically improve the experience :
-
- 1) The maintainer doesn't need to be worried at all times of an update which will break Discord.
- 2) People will not be locked out of the program while the maintainer runs to update it.
-
-"""
-
-import json
-import os
-import stat
-import sys
-from pathlib import Path
-
-config_home = os.environ.get("DISCORD_USER_DATA_DIR")
-if config_home is None:
-    config_home = {
-        "darwin": os.path.join(os.path.expanduser("~"), "Library", "Application Support"),
-        "linux": os.environ.get("XDG_CONFIG_HOME")
-        or os.path.join(os.path.expanduser("~"), ".config"),
-    }.get(sys.platform, None)
-
-if config_home is None:
-    print("[Nix] Unsupported operating system.")
-    sys.exit(1)
-
-config_dir_name = "@configDirName@".replace(" ", "") if sys.platform == "darwin" else "@configDirName@"
-
-settings_path = Path(config_home) / config_dir_name / "settings.json"
-settings_path_temp = settings_path.with_suffix(".json.tmp")
-
-if os.path.exists(settings_path):
-    with settings_path.open(encoding="utf-8") as settings_file:
-        try:
-            settings = json.load(settings_file)
-        except json.JSONDecodeError:
-            print("[Nix] settings.json is malformed, letting Discord fix itself")
-            sys.exit(0)
-else:
-    settings = {}
-
-# The module directory is pinned in the Nix store and cannot accept updates
-required_settings = {"SKIP_HOST_UPDATE": True, "SKIP_MODULE_UPDATE": True}
-
-missing_settings = {
-    key: value for key, value in required_settings.items() if settings.get(key) != value
-}
-
-if missing_settings:
-    settings.update(missing_settings)
-
-    os.makedirs(os.path.dirname(settings_path), exist_ok=True)
-
-    with settings_path_temp.open("w", encoding="utf-8") as settings_file_temp:
-        if settings_path.exists():
-            os.fchmod(settings_file_temp.fileno(), stat.S_IMODE(settings_path.stat().st_mode))
-        json.dump(settings, settings_file_temp, indent=2)
-
-    settings_path_temp.rename(settings_path)
-    print("[Nix] Disabled updates")
-else:
-    print("[Nix] Disabling updates already done")
diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
deleted file mode 100644
index d4489326f66f..000000000000
--- a/pkgs/by-name/di/discord/linux.nix
+++ /dev/null
@@ -1,311 +0,0 @@
-{
-  # Package metadata
-  pname,
-  source,
-  meta,
-  binaryName,
-  desktopName,
-  passthru,
-  moduleSrcs,
-  moduleManifest,
-  # Package utilities
-  disableBreakingUpdates,
-  stageModules,
-  # Feature flags (cross-platform)
-  withOpenASAR ? false,
-  withVencord ? false,
-  withEquicord ? false,
-  withMoonlight ? false,
-  # Disabling this would normally break Discord.
-  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
-  # enabled via other means, such as a declaratively linked settings.json
-  disableUpdates ? true,
-  # Feature flags (Linux exclusive)
-  withTTS ? true,
-  enableAutoscroll ? false,
-  # Package arguments
-  commandLineArgs ? "",
-  useFHSEnv ? true,
-  # Miscellaneous
-  lib,
-  stdenv,
-  makeShellWrapper,
-  gtk3,
-  brotli,
-  addDriverRunpath,
-  fetchurl,
-  makeDesktopItem,
-  autoPatchelfHook,
-  cups,
-  libdrm,
-  libuuid,
-  libxdamage,
-  libx11,
-  libxscrnsaver,
-  libxtst,
-  libxcb,
-  libxshmfence,
-  wrapGAppsHook3,
-  alsa-lib,
-  libgbm,
-  nspr,
-  nss,
-  libpulseaudio,
-  jq,
-  libcxx,
-  systemdLibs,
-  atk,
-  at-spi2-atk,
-  at-spi2-core,
-  cairo,
-  dbus,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  libglvnd,
-  libnotify,
-  libxcomposite,
-  libva,
-  libxcursor,
-  libxext,
-  libxfixes,
-  libxi,
-  libxrandr,
-  libxrender,
-  libxkbcommon,
-  pango,
-  pciutils,
-  pipewire,
-  libappindicator,
-  libdbusmenu,
-  wayland,
-  speechd-minimal,
-  openasar,
-  vencord,
-  equicord,
-  moonlight,
-}@args:
-
-let
-  inherit (source) version;
-
-  src = fetchurl { inherit (source.distro) url hash; };
-
-  targetPkgs =
-    pkgs:
-    (lib.attrValues {
-      inherit (pkgs)
-        libcxx
-        systemdLibs
-        libpulseaudio
-        libdrm
-        libgbm
-        alsa-lib
-        atk
-        at-spi2-atk
-        at-spi2-core
-        cairo
-        cups
-        dbus
-        expat
-        fontconfig
-        freetype
-        gdk-pixbuf
-        glib
-        gtk3
-        libglvnd
-        libnotify
-        libx11
-        libxcomposite
-        libuuid
-        libva
-        libxcursor
-        libxdamage
-        libxext
-        libxfixes
-        libxi
-        libxrandr
-        libxrender
-        libxtst
-        nspr
-        libxcb
-        libxkbcommon
-        pango
-        pciutils
-        pipewire
-        libxscrnsaver
-        libappindicator
-        libdbusmenu
-        wayland
-        ;
-
-      cc = lib.getLib pkgs.stdenv.cc.cc;
-    })
-    ++ lib.optionals withTTS [ pkgs.speechd-minimal ]
-    # nss is intentionally NOT in libPath: it would leak via LD_LIBRARY_PATH
-    # to xdg-open and break Firefox children when versions diverge (#514859,
-    # PR #186603)
-    ++ lib.optionals useFHSEnv [ pkgs.nss ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit
-    version
-    src
-    meta
-    disableBreakingUpdates
-    stageModules
-    ;
-
-  pname = if useFHSEnv then "${pname}-unwrapped" else pname;
-
-  libPath = if useFHSEnv then null else lib.makeLibraryPath (targetPkgs args);
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    brotli
-    jq
-  ]
-  ++ lib.optionals (!useFHSEnv) [
-    autoPatchelfHook
-    cups
-    libdrm
-    libuuid
-    libxdamage
-    libx11
-    libxscrnsaver
-    libxtst
-    libxcb
-    libxshmfence
-    wrapGAppsHook3
-  ];
-
-  buildInputs = lib.optionals (!useFHSEnv) [
-    alsa-lib
-    libgbm
-    nspr
-    nss
-    # The distro layout ships prebuilt `.node` modules:
-    # discord_dispatch is linked against openssl 1.1, discord_voice against libpulseaudio.
-    # Ignore the missing dependency on insecure openssl_1_1: discord_dispatch is
-    # effectively unused in practice.
-    libpulseaudio
-  ];
-
-  strictDeps = true;
-
-  dontUnpack = true;
-
-  dontPatchELF = useFHSEnv;
-  dontStrip = useFHSEnv;
-
-  autoPatchelfIgnoreMissingDeps = lib.optionals (!useFHSEnv) [
-    "libssl.so.1.1"
-    "libcrypto.so.1.1"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,opt/${binaryName},share/icons/hicolor/256x256/apps}
-
-    # The host distro is a brotli-compressed tar with all files under a `files/`
-    # prefix (the channel binary, libffmpeg.so, resources/, etc). Module distros
-    # follow the same format with module contents under `files/`
-    brotli -d < $src | tar xf - --strip-components=1 -C $out/opt/${binaryName}
-    chmod +x $out/opt/${binaryName}/${binaryName}
-
-    # The module directory layout must match what Discord's node runtime
-    # expects: modules/<name>/ (the moduleUpdater extracts zips into
-    # path.join(moduleInstallPath, moduleName) see processUnzipQueue)
-    ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: src: ''
-        mkdir -p $out/opt/${binaryName}/modules/${name}
-        brotli -d < ${src} | tar xf - --strip-components=1 -C $out/opt/${binaryName}/modules/${name}
-      '') moduleSrcs
-    )}
-    echo ${lib.escapeShellArg moduleManifest} > $out/opt/${binaryName}/modules/installed.json
-
-    # The updater creates pending even when module updates are disabled
-    mkdir -p $out/opt/${binaryName}/modules/{pending,discord_krisp/KMS/logs}
-
-    # Chromium 148 multiplies Plasma's GTK DPI scale by the native Wayland surface
-    # scale, which makes the UI too large. See #551645
-    wrapProgramShell $out/opt/${binaryName}/${binaryName} \
-        "''${gappsWrapperArgs[@]}" \
-        --run 'case ":''${XDG_CURRENT_DESKTOP:-}:" in *:KDE:*) discordKdeWayland=1 ;; *) unset discordKdeWayland ;; esac' \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --add-flags "\''${WAYLAND_DISPLAY:+\''${discordKdeWayland:+--force-device-scale-factor=1}}" \
-        ${lib.strings.optionalString withTTS ''
-          --run 'if [[ "''${NIXOS_SPEECH:-default}" != "False" ]]; then NIXOS_SPEECH=True; else unset NIXOS_SPEECH; fi' \
-          --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
-        ''} \
-        ${lib.strings.optionalString enableAutoscroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
-        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-        --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \
-        ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
-        --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d" \
-        --run '[ -t 1 ] || exec > /dev/null 2>&1' \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
-
-    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
-    # Without || true the install would fail on case-insensitive filesystems
-    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
-
-    ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
-
-    ln -s "$desktopItem/share/applications" $out/share/
-
-    runHook postInstall
-  '';
-
-  postInstall =
-    lib.strings.optionalString disableUpdates ''
-      for app in $out/opt/*/; do
-        jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
-          "$app/resources/build_info.json" > build_info.json
-        install -m444 build_info.json "$app/resources/build_info.json"
-      done
-    ''
-    + lib.strings.optionalString withOpenASAR ''
-      cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
-    ''
-    + lib.strings.optionalString withVencord ''
-      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-      mkdir $out/opt/${binaryName}/resources/app.asar
-      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
-      echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
-    ''
-    + lib.strings.optionalString withEquicord ''
-      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-      mkdir $out/opt/${binaryName}/resources/app.asar
-      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
-      echo 'require("${equicord}/desktop/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
-    ''
-    + lib.strings.optionalString withMoonlight ''
-      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-      mkdir $out/opt/${binaryName}/resources/app
-      echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
-      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
-    '';
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = "${binaryName} --url -- %u";
-    icon = pname;
-    inherit desktopName;
-    comment = meta.description;
-    genericName = "Instant Messenger";
-    categories = [
-      "Network"
-      "InstantMessaging"
-    ];
-    mimeTypes = [ "x-scheme-handler/discord" ];
-    startupWMClass = "discord";
-  };
-
-  passthru = passthru // {
-    inherit targetPkgs;
-  };
-})
diff --git a/pkgs/by-name/di/discord/metadata.nix b/pkgs/by-name/di/discord/metadata.nix
deleted file mode 100644
index 193774b55506..000000000000
--- a/pkgs/by-name/di/discord/metadata.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  discord,
-  discord-ptb,
-  discord-canary,
-  discord-development,
-}:
-let
-  variants = rec {
-    x86_64-linux = {
-      discord = rec {
-        branch = "stable";
-        binaryName = desktopName;
-        desktopName = "Discord";
-        self = discord;
-      };
-      discord-ptb = {
-        branch = "ptb";
-        binaryName = "DiscordPTB";
-        desktopName = "Discord PTB";
-        self = discord-ptb;
-      };
-      discord-canary = {
-        branch = "canary";
-        binaryName = "DiscordCanary";
-        desktopName = "Discord Canary";
-        self = discord-canary;
-      };
-      discord-development = {
-        branch = "development";
-        binaryName = "DiscordDevelopment";
-        desktopName = "Discord Development";
-        self = discord-development;
-      };
-    };
-    aarch64-darwin = {
-      discord = rec {
-        branch = "stable";
-        binaryName = desktopName;
-        desktopName = "Discord";
-        self = discord;
-      };
-      discord-ptb = rec {
-        branch = "ptb";
-        binaryName = desktopName;
-        desktopName = "Discord PTB";
-        self = discord-ptb;
-      };
-      discord-canary = rec {
-        branch = "canary";
-        binaryName = desktopName;
-        desktopName = "Discord Canary";
-        self = discord-canary;
-      };
-      discord-development = rec {
-        branch = "development";
-        binaryName = desktopName;
-        desktopName = "Discord Development";
-        self = discord-development;
-      };
-    };
-
-    default = x86_64-linux; # Used for unsupported platforms, so we can return *something* there.
-  };
-
-  meta = {
-    description = "All-in-one cross-platform voice and text chat for gamers";
-    downloadPage = "https://discordapp.com/download";
-    homepage = "https://discordapp.com/";
-    license = lib.licenses.unfree;
-    mainProgram = "discord";
-    maintainers = with lib.maintainers; [
-      artturin
-      _4evy
-      infinidoge
-      jopejoe1
-      Scrumplex
-      sophiebsw
-    ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-
-  sources = lib.importJSON ./sources.json;
-in
-lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ] (
-  pname:
-  let
-    args = (variants.${stdenv.hostPlatform.system} or variants.default).${pname};
-    platformName = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
-    source = sources."${platformName}-${args.branch}";
-  in
-  args
-  // {
-    inherit source;
-    meta = meta // {
-      mainProgram = args.binaryName;
-    };
-  }
-)
diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
deleted file mode 100644
index c283b7ca8057..000000000000
--- a/pkgs/by-name/di/discord/package.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{
-  # Package metadata
-  pname ? "discord",
-  source ? (callPackage ./metadata.nix { }).${pname}.source,
-  # Feature flags (cross-platform)
-  withOpenASAR ? false,
-  withVencord ? false,
-  withEquicord ? false,
-  withMoonlight ? false,
-  # Disabling this would normally break Discord.
-  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
-  # enabled via other means, such as a declaratively linked settings.json
-  disableUpdates ? true,
-  # Feature flags (Linux exclusive)
-  withTTS ? true,
-  enableAutoscroll ? false,
-  # If true, the resulting derivation will be made using buildFHSEnv to wrap the inner
-  # Discord package. If false, the unwrappedDiscord package will be returned directly.
-  # Setting this value to false is not recommended, as Krisp will refuse to load due
-  # to the Discord binary being patched.
-  useFHSEnv ? stdenv.hostPlatform.isLinux,
-  # Package arguments
-  commandLineArgs ? "",
-  unwrappedDiscord ? null,
-  # Miscellaneous
-  lib,
-  stdenv,
-  buildFHSEnv,
-  writeShellScript,
-  runCommand,
-  callPackage,
-  fetchurl,
-  python3,
-  # Discord mods
-  openasar,
-  vencord,
-  equicord,
-  moonlight,
-}@args:
-
-let
-  inherit (stdenv.hostPlatform) isLinux;
-
-  metadata = (callPackage ./metadata.nix { }).${pname};
-  inherit (metadata)
-    meta
-    binaryName
-    desktopName
-    self
-    branch
-    ;
-
-  pkgArgs = removeAttrs (args // metadata // { inherit source; }) [
-    "branch"
-    "self"
-    "unwrappedDiscord"
-    "buildFHSEnv"
-    "writeShellScript"
-    "runCommand"
-    "callPackage"
-    "python3"
-  ];
-
-  discordMods = [
-    withVencord
-    withEquicord
-    withMoonlight
-  ];
-  enabledDiscordModsCount = builtins.length (lib.filter (x: x) discordMods);
-
-  inherit (source) version;
-
-  moduleSrcs = lib.mapAttrs (_: mod: fetchurl { inherit (mod) url hash; }) source.modules;
-
-  moduleVersions = lib.mapAttrs (_: mod: mod.version) source.modules;
-
-  moduleManifest = builtins.toJSON (
-    lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions
-  );
-
-  configDir =
-    if isLinux then
-      "\${DISCORD_USER_DATA_DIR-\${XDG_CONFIG_HOME:-$HOME/.config}}/${lib.toLower binaryName}"
-    else
-      let
-        configDirName = lib.replaceStrings [ " " ] [ "" ] (lib.toLower binaryName);
-      in
-      "\${DISCORD_USER_DATA_DIR-$HOME/Library/Application Support}/${configDirName}";
-
-  # Link the whole directory so Discord's native module boundary check sees
-  # the same real path for the module root and the modules it contains
-  # See https://github.com/NixOS/nixpkgs/issues/580512
-  stageModules = writeShellScript "discord-stage-modules" ''
-    store_modules="$1"
-    modules_dir="${configDir}/${version}/modules"
-    rm -rf "$modules_dir"
-    mkdir -p "$(dirname "$modules_dir")"
-    ln -s "$store_modules" "$modules_dir"
-  '';
-
-  disableBreakingUpdates =
-    runCommand "disable-breaking-updates.py"
-      {
-        pythonInterpreter = python3.interpreter;
-        configDirName = lib.toLower binaryName;
-        meta.mainProgram = "disable-breaking-updates.py";
-      }
-      ''
-        mkdir -p $out/bin
-        cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
-        substituteAllInPlace $out/bin/disable-breaking-updates.py
-        chmod +x $out/bin/disable-breaking-updates.py
-      '';
-
-  # Remove arguments not supported by the Darwin package.
-  platformPkgArgs =
-    if isLinux then
-      pkgArgs
-    else
-      removeAttrs pkgArgs [
-        "withTTS"
-        "enableAutoscroll"
-        "useFHSEnv"
-      ];
-  finalUnwrapped =
-    if unwrappedDiscord != null then
-      unwrappedDiscord
-    else
-      callPackage (if isLinux then ./linux.nix else ./darwin.nix) (
-        platformPkgArgs
-        // {
-          inherit
-            pname
-            passthru
-            disableBreakingUpdates
-            stageModules
-            moduleSrcs
-            moduleManifest
-            ;
-        }
-      );
-
-  passthru = {
-    # make it possible to run disableBreakingUpdates and stageModules standalone
-    inherit disableBreakingUpdates stageModules;
-    # Exposed so reviewers can inspect which distro modules are pinned
-    inherit source moduleVersions;
-    updateScript = {
-      command = ./update.py;
-      supportedFeatures = [ "commit" ];
-    };
-
-    unwrappedDiscord = finalUnwrapped;
-
-    tests = {
-      withVencord = self.override {
-        withVencord = true;
-      };
-      withEquicord = self.override {
-        withEquicord = true;
-      };
-      withMoonlight = self.override {
-        withMoonlight = true;
-      };
-      withOpenASAR = self.override {
-        withOpenASAR = true;
-      };
-      noFHSEnv = self.override {
-        useFHSEnv = false;
-      };
-    };
-  };
-
-in
-assert lib.assertMsg (
-  enabledDiscordModsCount <= 1
-) "discord: Only one of Vencord, Equicord, or Moonlight can be enabled at the same time";
-if useFHSEnv then
-  assert lib.assertMsg isLinux "discord: buildFHSEnv is only available on Linux";
-  buildFHSEnv {
-    inherit
-      source
-      pname
-      meta
-      version
-      passthru
-      stageModules
-      disableBreakingUpdates
-      ;
-
-    inherit (finalUnwrapped.passthru) targetPkgs;
-
-    src = fetchurl { inherit (source.distro) url hash; };
-
-    extraInstallCommands = ''
-      ln -s ${finalUnwrapped}/share $out/share
-
-      # Without || true the install would fail on case-insensitive filesystems
-      ln -s $out/bin/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
-    '';
-
-    executableName = binaryName;
-
-    runScript = "${finalUnwrapped}/bin/${binaryName}";
-  }
-else
-  finalUnwrapped.overrideAttrs (oldAttrs: {
-    passthru = (oldAttrs.passthru or { }) // passthru;
-  })
diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
deleted file mode 100644
index f42468d64e9d..000000000000
--- a/pkgs/by-name/di/discord/sources.json
+++ /dev/null
@@ -1,702 +0,0 @@
-{
-  "linux-canary": {
-    "distro": {
-      "hash": "sha256-3ZPca4g2wZRks4rAZGc/NS4QqjLDQGKTRyxXtGWcs4Y=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-tLYupZYmSQ2B94XyZGQnQ/uxoCEQVo4oJGuTxikZdH4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_desktop_core/4/full.distro",
-        "version": 4
-      },
-      "discord_dispatch": {
-        "hash": "sha256-l8MjEBW+jYV0nnmgrsp9r59AwvYGnBzyfS+pKGQjFuI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-550pSZmHB+D56Qwax4cKMRcQX8lQ6K80883F+D7Hx18=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-IWDRVdU6ihy9WllOLQoBcAHz958x+lYMkFE4zoc2ERA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-C6Qh7VJcpF4suCLv3+nVy6FXYVIgw1WD9YsspyO2flo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-/Kzz+qxJKbw68VVrROkk9JjjaO0JOH6+/PD61MjkyoM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-92dBYHGrMhLM5Tzt4BguTzh1IGrH0vnWyPS/3TDk53A=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-4uNxDiOnVWnADGw1Iz9bPcXuX9Sx5IWBpxNzndvHOWs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-lS+3o2mWur4DBSl4HII/+xNGQ/3fars+fQP3Tjqcy84=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-yu6joEY97DrN9xtem788/O8hh4khK7yJCrjSWQd2hjo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-AhumrHWVszq6t2NSvwBkkeG/5hMFV7zpMnlHFLa6zag=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_utils/7/full.distro",
-        "version": 7
-      },
-      "discord_voice": {
-        "hash": "sha256-D66a4ONqX/dQ9bJP9kshYbubL4GoWJm6v1miKj9QCME=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-cUhTNs/xcsfLcpsENavUnMljFqgWe2WLpR5sZb1l8EY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2600/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.2600"
-  },
-  "linux-development": {
-    "distro": {
-      "hash": "sha256-BW6T778jsMugZpuHCO7ThaBBRg9LfGeYEQEjNGRUje8=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-Iaa5rd/fobfMlnVh1OrZuogN1EHk1io3Gxs2Maz4o1g=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-3791UnQcG0ZI1KC+tukshxSnJK27pdSzITzoMAxQiJs=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-UBEscWUY9mYwXZeapQMSHBCMqpBhXw3ppA3MePCAX4Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-82WuPSbbENn9wV3Kj9jgzbcI+DU0GAFH83+oqJe9Fhg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-MFYKBtY3T51CydwoXptKVRQRWgiPD3xC57oWkDoFVtU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-liGk9a7fXCRIXVzIYgwBRQJ0OaC6RcnYj4Y/ihAT1ns=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-jcHsEX+Uo1SfAPmqVquSuHZ/FgGge47TitANV7opOd4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-f45nRajRgdYArJi8Ky6DNDnKRslUqOUFsVoIozK67Rk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-xJHgQqptRX/z+KSYDpfnz3/SWt13cn825d50P1LdXRY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-8iVGitbdybR7tGrRj/Ud7ZXUfvAgGlHtJHwws8prTpU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-s1eqGuB4nRIjbyS/KRZ7Cv/x3DqKlVh54hZtkOVBvzM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-POtkvhkYy354VdkqDggvoiRByRuEfQbv7V2OMNBhUQA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-3X/zNd7+qVh9ZKo+MhYQXS/ITy3ZzHZEe69v05laQ3Q=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1049/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.1049"
-  },
-  "linux-ptb": {
-    "distro": {
-      "hash": "sha256-htbqb8F22BpZpKJg4i07++mXD3wao6uoE7xMY4ooCtA=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-m9pav4g/PVCWsXDDBrIlXrG2Kb2HzZ0PkdgbwdvRM30=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-y5aKNUxGWVN1vCrsFMmmRqK1QNAmG4qG8PClozvJf68=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-5DJ/vs2SC90ySh20Z+GL0t3jJbQAaB5CmAkHQOldSlk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.237/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.237"
-  },
-  "linux-stable": {
-    "distro": {
-      "hash": "sha256-gDRxPuHigKG9K+8famQC8VyN9VunMSvd/l6eAkI4HvA=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-/AzUWQdxZiBZvpbnIgaos/MYB3mdlarpmhK1jbTB4Ks=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-SshlHjJmvbBP2F4e1jhxA4VtRTWFH5hJJ0caaXKo6/M=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-AMnTDt/OVdr8Z4Xqkz8J9dfLWFTi8X+P9m7Qc61wm5U=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-Rd6D/AJ3KjDcCe/39aj8FMGkRe5F+FjmW8M1Li7GxPU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-w6crnnaZjcIgwKi7qUoZRGBx7xHKpGxxbhOHRGMizqs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-er7y0lH/0wMYXuFRrucTgIrrrAtQxaJ6a8Aq9o9XB+8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-T/MceBMYurqOj6j03/AGXBNH1Znth+5UebXjhCVGTao=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-E7IDAhllVoiuxY7UNVPilpzwVHNcbY3xmFaJIP5P3xY=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-aUSw53kBHXv5QHUlKrYzaqLseIrrnYjWdQU/6bBdEsI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-ldEGaAhR3x9SoBkwFUIoeCjNdAvFTxMojnofwOYRl4o=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-b32xHMPcgF0142X9K51Tn+8l0fGOrmNxcSAXM93VA6w=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.177/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.177"
-  },
-  "osx-canary": {
-    "distro": {
-      "hash": "sha256-KhFZTAC1a50fkfygJ9eT3qrdoHgwCDrnd2NFu85iBPk=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-RuHahYynw7KqFZoCvGg3RqF6o2murD0lH94fBm6/E3o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-yBmlQbWiMKh7Ft1YSan9XHgCSmFtw/XuIUGQhrgA97c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_desktop_core/4/full.distro",
-        "version": 4
-      },
-      "discord_dispatch": {
-        "hash": "sha256-ZnMOK1W1N2fKHBoLz0kU+DDAH8JgrNUjhbyfn9qdOQo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-oTPxPNM2NndikGUjDIsSgi6Fylfkwby99rl3VWUcFtI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-H3GaArRXNQ+78KSNNep57i0BQ4eleBGdUkRopiy9lng=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-gxLkf8uuEF/NzNMGBKq3SP//2UW7IzTUu6oUUSIprfA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-u77YzCOkogLgiPp/xsrzZiCrt1E/z8Pmy3pNXc/egkg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-+yymNLk6VCC6oUfXi6prNoSd/lmOcEKZBgmVdBZI45w=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-WyRdpJvTGzX7OBmVpWe2rrJbQOEcN2bL/62Qc4WgZls=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-okt/iBQ6ciZmd/eQUJtqYg6ATBIyPITajaEvE1l283c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-MJt9mvEfxNkMIqtgCmlZM4+8f9c+xh65/F383mpzBmI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-whQWrkkimCC06dVSbmGpBfeqDBm7YlDlvOUrJlyGiQo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-KwbYklhBeBVfIhD/ppGKH62yTC6YYfLa2EcaTK9sgKw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-680HczMSUemN9a2P/E73ynHEGytwsqUeXXbjcpVLe84=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_utils/7/full.distro",
-        "version": 7
-      },
-      "discord_voice": {
-        "hash": "sha256-SImZ7iUQ4RQylWl4MXtZwjvIMzA8E3z40d2TI3VS9wo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-4O77yHW7mViksgqOc8HM6iIyDA3dqJ2NpdDv54V+NOQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-gZQHgXZU2gxjfEnCkiLcOKezNj0F48FmhAlYh9oFtLM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1681/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.1681"
-  },
-  "osx-development": {
-    "distro": {
-      "hash": "sha256-UJ7WyMJfPEGiHcoO6TQIDhE2YSXJV60Bl0t9K3/LYaQ=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-G5hTMmnjmh/xXFpJ1MlM4xSk5Hj8j8yrfc+JNjGLldU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-2GJAEPT7bDJKdoiMz8P4rP7q+tRj7qpIGrhzACFfUK4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-pLkSlaYQGcFu+vonYf3AgKptNZ6cSGDIZ3iewne+V+s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-ukFFQbh8aEgmbYPSOHeI4zMHGPxm8+44Vq3+16renxQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-KuZqVAYktSVIGL+mV33K3Y8qzBmrGjZG45Kz863DCKE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-NZaDF8RKFpKUsYZG0OZE3KTdjRIh1FEospHvxym77PQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-HnHhsgevWv6GJfDgamehfqW6WaJriLBkxBPJa+TR93s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-IG9W94IWAm5x6RqUGyZyXA+1le0YskT3iDii4NT1AVQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-IbrCy99KHnx4lVGx6qo5ATsKCBDO01r6wPLRARZADUk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-lmNFWmpf1mtb0vhsELtrd6h/wXWP6zhLp2PwGlxD4Yk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-pi6NHKBc2gvNqJ0cEWZ5Uk+W0XW+l/EyFF4VlmUVWLo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-bSeC1zeAKeJBSYakohjHlxwUN04VGWpvdkb22Y/nf5U=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-EZ18fhFDWHs5L3Gsju7OisyuCQMnzAlOhAbhnjqdFJw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-l9b5GYMGKQB/oXixPp6Zewzgk6UDyhOKQZS6iJujszM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-OpZ32XKtpAUKT+IDRnGPh+NxrqiQPz3M1OATjyNwd2w=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-8cOobdN334hujrhpt3no8FzqQW9fZSn4wXcEsF/EbRo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-SLGQ8f0+IHQwS7RuO57+X+Y57QPE+8BfAr9KLCWYnjc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1069/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.1069"
-  },
-  "osx-ptb": {
-    "distro": {
-      "hash": "sha256-txFB0H489va3EPAkfxGGX3pARveMoeAL0ztgt6GNI7s=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-Un5ZVwXIf7or7GdCp+eVK3PP0OEooOU/iLR8cObuX5Y=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-8g0BVnkz3B16bBE9g5wB1tx1YKbuuSL/ayRWlBlUgv0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-8/nYDgR1wplpQtOU0tQNWTDV5y3GB0D/UG9abR7+WFs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-d7/y/nfdBo7du5rnk7Irvg7+xmenEgFZ0aXfGawNG6o=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-1v9htoP7L+mStueO+I+7oOZ4IatBjFQXqxgMpQvQNus=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-S8Rwcm9NFP2dnQM/WJof89pG/RDIiQ0DUEQb7gVwoWg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-42duyXg6G/m0jd7ICtFGl1s+AmDlgH/56JAb1yACzLc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-dQUy4YrjjMdPxvGu4A/Q8XZknD/I0txu94/EVpI9CYQ=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-34fuia0Z1TDQM8FbpITXYDhuBm7S7vL1epQn4CA3/YM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-tqhsARwPEOdEY+tMG2WSooUMAZGMuluWWh6yQVSFWIQ=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-xWdhckQr2U9n2O8GBstmzQaUL1J48MyBthatBibFvoc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-EgeutWTgzJhTmWkLpMwKYFNI2mgD59BjUHKgd//5JJE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-4GjvkhWOlbIQdT8NzLnwJCLeP09igsxLDVEaxhTnBeA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-FX3UTJ1P1IIIIoDdH/GpT9FHuJn1c+WvbCuTR3HjgQo=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-JWasr9NLaZOEyAJoe+fZ53RPMzcgvY7Vh2wR40QPCTc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.280/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.280"
-  },
-  "osx-stable": {
-    "distro": {
-      "hash": "sha256-PgHMUz+T3cEyJ1dYde0swdvIzyFfUJEqM+53IAG8GmQ=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-mFVdMdv2Y5HI6Rg04Gs8PhYebQbWWku69FNhmYw7eRs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-rFODvaCKEwwyWwb3GaC0ozPLSj5Vt5DqsoO89tzjXOE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-HfS5U9ebu+BxzmzuGRFVKScHul+FWIHOeCDKAPxnqb8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-h51c/rfOrjNvuI+ODkWVBEXEDHm2n0xQyOhx4+vYnLc=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-ccgtzWoKdMl6yj8oITUamv0o47TsBuiA/GwoR7t5VgY=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-Bn6Uovzfc5ho6rZkLzmpDNJyDUSv9eE9W2sRPkaOLPU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-i9bHChAEf3JzS2zzYlDGPWsRiA2di/VmnKBquQCb1UQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-iBs2SkjVTp92qw3anGUt16g4b9L58/PhCE5wAZ+raWg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-KKOfScZHJcu3uu7DiwoiaTVtmiCNvf3BZx8zdfDAMSA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-nUfHxPdSZWORfkHv9X/YC6l2y+I1Q2WRk2hjupKW9eQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-Eq4ML6bEDNKB+6ZhX7LN20suYaBO05idIzA0GaflqKs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-MNpBG4uV0LofJYq/x27sLY0GKo00kayPnswRiLnoK9o=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-/CbXhqEjb3sQouGwwP8KwVCT2tUxcBa42p7Fe5/Ie5U=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-cntmApivc0ip7HNdLZSFKzCoT8paPcokSzFWE6exaDc=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-zqtGaHYbVAMvcdF8gTzR0bFFd3/WJQiuDo29YJjL8GM=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-qes2KopvJC5gZqvBv6WfE89AAWPjZgEMdgw2knh7Hj0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-VzKrvTkIkPlb7o1odUijYacaFt+CLZ16fJsRgRm5828=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.429/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.429"
-  }
-}
diff --git a/pkgs/by-name/di/discord/update.py b/pkgs/by-name/di/discord/update.py
deleted file mode 100755
index df41fdac1811..000000000000
--- a/pkgs/by-name/di/discord/update.py
+++ /dev/null
@@ -1,157 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p python3
-
-from dataclasses import asdict, dataclass, field
-from enum import StrEnum
-from typing import List
-import base64
-import json
-import urllib.request
-import os.path
-
-
-class Platform(StrEnum):
-    LINUX = "linux"
-    MACOS = "osx"
-
-
-class Branch(StrEnum):
-    STABLE = "stable"
-    PTB = "ptb"
-    CANARY = "canary"
-    DEVELOPMENT = "development"
-
-
-class Kind(StrEnum):
-    # Brotli-compressed host + module distros from the distributions API
-    DISTRO = "distro"
-
-
-@dataclass(frozen=True)
-class Variant:
-    platform: Platform
-    branch: Branch
-    kind: Kind
-
-
-# The distributions API rejects requests that don't send a Discord-Updater
-# User-Agent, so we can't identify ourselves as Nixpkgs here
-DISTRO_USER_AGENT = "Discord-Updater/1"
-
-
-def serialize_variant(variant: Variant) -> str:
-    return f"{variant.platform}-{variant.branch}"
-
-
-def distro_manifest_url_for_variant(variant: Variant) -> str:
-    return f"https://updates.discord.com/distributions/app/manifests/latest?channel={variant.branch.value}&platform={variant.platform.value}&arch=x64"
-
-
-@dataclass
-class DistroRef:
-    url: str
-    hash: str
-
-
-@dataclass
-class DistroModule:
-    version: int
-    url: str
-    hash: str
-
-
-@dataclass
-class DistroSource:
-    version: str
-    distro: DistroRef
-    modules: dict[str, DistroModule] = field(default_factory=dict)
-    kind: Kind = Kind.DISTRO
-
-
-def fetch_distro_manifest(variant: Variant) -> dict:
-    url = distro_manifest_url_for_variant(variant)
-    req = urllib.request.Request(url, headers={"User-Agent": DISTRO_USER_AGENT})
-    with urllib.request.urlopen(req) as response:
-        return json.loads(response.read())
-
-
-def version_triple_to_str(triple: list) -> str:
-    return ".".join(str(x) for x in triple)
-
-
-def sri_from_sha256_hex(hex_hash: str) -> str:
-    return "sha256-" + base64.b64encode(bytes.fromhex(hex_hash)).decode("utf-8")
-
-
-def fetch_distro_source(variant: Variant) -> DistroSource:
-    manifest = fetch_distro_manifest(variant)
-
-    distro_url = manifest["full"]["url"]
-    modules = {
-        name: DistroModule(
-            version=mod["full"]["module_version"],
-            url=mod["full"]["url"],
-            hash=sri_from_sha256_hex(mod["full"]["package_sha256"]),
-        )
-        for name, mod in manifest["modules"].items()
-    }
-
-    return DistroSource(
-        version=version_triple_to_str(manifest["full"]["host_version"]),
-        distro=DistroRef(
-            url=distro_url,
-            hash=sri_from_sha256_hex(manifest["full"]["package_sha256"]),
-        ),
-        modules=modules,
-    )
-
-
-def main():
-    variants: List[Variant] = [
-        Variant(Platform.LINUX, Branch.STABLE, Kind.DISTRO),
-        Variant(Platform.LINUX, Branch.PTB, Kind.DISTRO),
-        Variant(Platform.LINUX, Branch.CANARY, Kind.DISTRO),
-        Variant(Platform.LINUX, Branch.DEVELOPMENT, Kind.DISTRO),
-        Variant(Platform.MACOS, Branch.STABLE, Kind.DISTRO),
-        Variant(Platform.MACOS, Branch.PTB, Kind.DISTRO),
-        Variant(Platform.MACOS, Branch.CANARY, Kind.DISTRO),
-        Variant(Platform.MACOS, Branch.DEVELOPMENT, Kind.DISTRO),
-    ]
-
-    sources = {}
-
-    for v in variants:
-        sources[serialize_variant(v)] = asdict(fetch_distro_source(v))
-
-    sources_path = os.path.join(os.path.dirname(__file__), "sources.json")
-
-    with open(sources_path , 'r') as file:
-        old_versions = json.load(file)
-
-    with open(sources_path , "w") as f:
-        json.dump(sources, f, indent=2, sort_keys=True)
-        f.write("\n")
-
-    commitInfo = [{
-        "attrPath": "discord",
-        "oldVersion": old_versions["linux-stable"]["version"],
-        "newVersion": sources["linux-stable"]["version"],
-        "files": [ sources_path ],
-        "commitMessage": "discord: update various",
-        "commitBody": (
-            f"discord-canary: {old_versions["linux-canary"]["version"]} -> {sources["linux-canary"]["version"]}\n"
-            f"discord-development: {old_versions["linux-development"]["version"]} -> {sources["linux-development"]["version"]}\n"
-            f"discord-ptb: {old_versions["linux-ptb"]["version"]} -> {sources["linux-ptb"]["version"]}\n"
-            f"discord: {old_versions["linux-stable"]["version"]} -> {sources["linux-stable"]["version"]}\n"
-            f"pkgsCross.aarch64-darwin.discord-canary: {old_versions["osx-canary"]["version"]} -> {sources["osx-canary"]["version"]}\n"
-            f"pkgsCross.aarch64-darwin.discord-development: {old_versions["osx-development"]["version"]} -> {sources["osx-development"]["version"]}\n"
-            f"pkgsCross.aarch64-darwin.discord-ptb: {old_versions["osx-ptb"]["version"]} -> {sources["osx-ptb"]["version"]}\n"
-            f"pkgsCross.aarch64-darwin.discord: {old_versions["osx-stable"]["version"]} -> {sources["osx-stable"]["version"]}\n"
-        )
-    }]
-
-    print(json.dumps(commitInfo))
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index b4064446f04e..8d9debb6bca0 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -8,10 +8,10 @@
   pnpmConfigHook,
   stdenv,
   nix-update-script,
-  discord,
-  discord-ptb,
-  discord-canary,
-  discord-development,
+  discord-electron,
+  discord-electron-ptb,
+  discord-electron-canary,
+  discord-electron-development,
   buildWebExtension ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -72,9 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
         "^(\\d{4}-\\d{2}-\\d{2})$"
       ];
     };
-    tests = lib.genAttrs' [ discord discord-ptb discord-canary discord-development ] (
-      p: lib.nameValuePair p.pname p.tests.withEquicord
-    );
+    tests = lib.genAttrs' [
+      discord-electron
+      discord-electron-ptb
+      discord-electron-canary
+      discord-electron-development
+    ] (p: lib.nameValuePair p.pname p.tests.withEquicord);
   };
 
   meta = {
diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index fa0f146ab4b7..58ca15686ee8 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -7,10 +7,10 @@
   nodejs,
   fetchFromGitHub,
   nix-update-script,
-  discord,
-  discord-ptb,
-  discord-canary,
-  discord-development,
+  discord-electron,
+  discord-electron-ptb,
+  discord-electron-canary,
+  discord-electron-development,
 }:
 let
   pnpm = pnpm_10;
@@ -67,9 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = lib.genAttrs' [ discord discord-ptb discord-canary discord-development ] (
-      p: lib.nameValuePair p.pname p.tests.withMoonlight
-    );
+    tests = lib.genAttrs' [
+      discord-electron
+      discord-electron-ptb
+      discord-electron-canary
+      discord-electron-development
+    ] (p: lib.nameValuePair p.pname p.tests.withMoonlight);
   };
 
   meta = {
diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 1bf470bb9b29..b67f65b640af 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -6,10 +6,10 @@
   nodejs,
   asar,
   unzip,
-  discord,
-  discord-ptb,
-  discord-canary,
-  discord-development,
+  discord-electron,
+  discord-electron-ptb,
+  discord-electron-canary,
+  discord-electron-development,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -67,9 +67,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # Only has a "nightly" tag (untaged version 0.2 is latest) see https://github.com/GooseMod/OpenAsar/commit/8f79dcef9b1f7732421235a392f06e5bd7382659
       hardcodeZeroVersion = true;
     };
-    tests = lib.genAttrs' [ discord discord-ptb discord-canary discord-development ] (
-      p: lib.nameValuePair p.pname p.tests.withOpenASAR
-    );
+    tests = lib.genAttrs' [
+      discord-electron
+      discord-electron-ptb
+      discord-electron-canary
+      discord-electron-development
+    ] (p: lib.nameValuePair p.pname p.tests.withOpenASAR);
   };
 
   meta = {
diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 3c94f4d07253..e0f9e67f0a6d 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -11,10 +11,10 @@
   pnpmConfigHook,
   stdenv,
   writeShellScript,
-  discord,
-  discord-ptb,
-  discord-canary,
-  discord-development,
+  discord-electron,
+  discord-electron-ptb,
+  discord-electron-canary,
+  discord-electron-development,
   buildWebExtension ? false,
 }:
 let
@@ -90,9 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
       exec nix-update --version "$latestTag" "$@"
     '';
 
-    tests = lib.genAttrs' [ discord discord-ptb discord-canary discord-development ] (
-      p: lib.nameValuePair p.pname p.tests.withVencord
-    );
+    tests = lib.genAttrs' [
+      discord-electron
+      discord-electron-ptb
+      discord-electron-canary
+      discord-electron-development
+    ] (p: lib.nameValuePair p.pname p.tests.withVencord);
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef01b5678298..d672ca8c02e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7606,6 +7606,11 @@ with pkgs;
 
   inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
 
+  discord = discord-electron;
+  discord-ptb = discord-electron-ptb;
+  discord-canary = discord-electron-canary;
+  discord-development = discord-electron-development;
+
   djview4 = djview;
 
   dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
