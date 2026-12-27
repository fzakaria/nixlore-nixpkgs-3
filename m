From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: expose Electron channels separately from Phoenix
Date: Sun, 27 Dec 2026 17:17:02 +0000
Message-ID: <608133.patch.89e6632fe938@nixpkgs.nixlore.dev>
In-Reply-To: <608133@nixpkgs.nixlore.dev>
References: <608133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608133/commits/89e6632fe938f9dd0dbfb107fc494dabb6484e77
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
index 000000000000..3c11e52daa10
--- /dev/null
+++ b/pkgs/by-name/di/discord-electron/sources.json
@@ -0,0 +1,702 @@
+{
+  "linux-canary": {
+    "distro": {
+      "hash": "sha256-uzTAVqVbxFyskGfFPXrYHSWDDW3sFFbbbJM6zQou10A=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-jbWqZh9BsP0TN9DVtZVkmLSyBXUvt3TvKoEPvt+eUiA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-AEdXq6aXdmjIIxF5ZHoIhYxqI19nmoKpOxqyAIEw5hE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-TzULoM8+PSZSGKZh2aMyJG+QLlbHYRb0VRE4B2zt62o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-x6UxdFtOJ8NHXAkQFetgzjHg1M6gREVXvhX+09w/rEc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-MDuE22C1zcwU8JuL4prM58JQ24fRd3AdrUOahYyhskA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-6ytMdpTgz1FbZD1I/rBPBxDzplMiOrEoP+BrVrY+CNg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-zJ4j9cex854rf/UEQ633BdGmVD4ikeUrZJs4ndnzUFg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-RRgxRRp79l1VJ1aWVOTsH1KiZyFg/M+/NFi2OJB7/V0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-/rflH3SPDApTgJezgeMbeOBo2fctXQjE9HLYU3dLdX0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-yu6joEY97DrN9xtem788/O8hh4khK7yJCrjSWQd2hjo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-HVgedMFpnQiuyXX+WqyKmsyrpPMqhsUfkTLv+OtR+Rc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_utils/3/full.distro",
+        "version": 3
+      },
+      "discord_voice": {
+        "hash": "sha256-sfP48ve6Ig06+btc4RLk8smPp63mH6MgCZzfkAMDU/o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-1v9RQJukEX2pFZkZd3kcFOFyQ4rgODM4cvO9IaTrYww=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.2553"
+  },
+  "linux-development": {
+    "distro": {
+      "hash": "sha256-mNqNO+l7F0dKFdSoXw9hYfBqQlUz9Fad10J3pB4RZrU=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-3NLEodPaxdJW4vx+9g2EFIhL7WSU1lIRVpqU3N3rhz8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-zWxIjrkHxhV2G/iT1sM3WuiQZ7Ks4MzmhMgd+ILshvw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-UBEscWUY9mYwXZeapQMSHBCMqpBhXw3ppA3MePCAX4Y=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-82WuPSbbENn9wV3Kj9jgzbcI+DU0GAFH83+oqJe9Fhg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-MFYKBtY3T51CydwoXptKVRQRWgiPD3xC57oWkDoFVtU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-B/5juNjSJToB8CveM0ehz4bdHAOd7MO+irwxvY39Pm0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-jcHsEX+Uo1SfAPmqVquSuHZ/FgGge47TitANV7opOd4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-5A6UTBp7sIev1Jr81D1uK3o5yr6/H4cHKaeNhpfjx1A=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-TQSlW0lehvKCV1uP2lYeFvvS5DJShlm/NuGkuUWjNoc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-8iVGitbdybR7tGrRj/Ud7ZXUfvAgGlHtJHwws8prTpU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-Q73+aD7D4VNUZ1CguoZjR7xPrYogzLPLo80QdyzILjw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-9fXXbhIsd+NWVry2nZGe2s/3JVp2F43oKpBV0QL+IvM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-3X/zNd7+qVh9ZKo+MhYQXS/ITy3ZzHZEe69v05laQ3Q=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.1041"
+  },
+  "linux-ptb": {
+    "distro": {
+      "hash": "sha256-SW9ZhTymarBXnlDO81IDv2tQ/x7+sN7yIgPHaqwT18Q=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-9YkpeZBOkQRMrWK8DHl8RHXyfx6QmmXSsdL9tOR6kcc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-QmXRI7nbQQA/C/L8u/iyr1WM26oDKbycYyugfIkmdow=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-ywfLUSGdNnO9UQfdCKa4ZFyMIl5B+ZQhZAePHJQnzzU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.231"
+  },
+  "linux-stable": {
+    "distro": {
+      "hash": "sha256-j2vRAbyDDid/SW7y0PVBHRa5PaT7e520ZF8YPQotpq8=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-ce9eed+yDEUV7S4WL9jW2DxEA7X3AVx0nM9R/BthrFw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-4YDM+wQut/RBMhkhxdxmsninQJRW3lfpD/jt1I0DE8s=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-I097rVJFaZxh7hEV2/LzWApJcLeSFSMgi1eYSxU7OCo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.173"
+  },
+  "osx-canary": {
+    "distro": {
+      "hash": "sha256-afOZKppiuNHqs7eDnTk6GLyQ13g2OUzErNRFeSGRTDQ=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-Nq26xDqqrs82i5Om4mk0LMH8RVVRq1MsJlqFx07hq7c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-6LFE+Xp4EXTKx+TZquzG/Nq3WREXunfa2/4BusSGeyA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-r0AgGnhRCtS42wvrC6XcRA3uar2N8szeLI77q+3opPA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-0B4NI5NY6jbLwIJQ6KoIKGM4sPjThLd7aTnjTK9uuS8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-iRnK1S4ASWznXDRkNZjHqB4B8NexTjsxP7+0a+arQ9k=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-CmONDmxnhzB7bk2Dg31QN0Nw3g4nQeK06rpLB4MdgQU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-AT6yfUGKeHOKyCLAk8jjw5MK0OwfxTXokgEjI8P3Qbs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-gn73Z94EYf97yTlMAY6G7VyYRwY3FzLFMCSoRgykTos=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-vYMg1iRkL5LTN3OhykXtZdC4HjDDwz6kqrjEinonpJ8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-K03NooaSD92O98O3uU2Cw1CBjZ+yBT/uKar66VxHE2s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-E9AU1N2JeZcLw6hD3Gd9xzpbfwDa4UfWGQMAQVWW1Wk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-4FHzxTkOk/OAMuTO8fHB9wfsbgkkAfIhKIhQBW7Doqc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-jnn1tKm3e4bW/9HX/sErxq0EXJEVpYycJTl/F9kLUto=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_utils/3/full.distro",
+        "version": 3
+      },
+      "discord_voice": {
+        "hash": "sha256-bFLsamCKxtK6Ikbch91Rlxto9kFBLhpKZOCBG3Pcw0o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-jRfftXJ1JkQQvAZBAwyUnVhYMZZr+sFg4CDxRlNt7io=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-0s6vHCL7j79YkOMae5FOs0isuFEK9neFFEWfeKUKJF8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.1634"
+  },
+  "osx-development": {
+    "distro": {
+      "hash": "sha256-qDM1xkDv7RXWGn6kquoApqI0HZhIaATcwINeUlaC0kg=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-zMyT52qnme7SN//afB6flPCIRUhXXDmMYKC+rEWP1Ik=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-K2/Ifm1z9PdvXqe8nUBO5AVtd0LxOQ0hZCeXEkemqzE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-5VEGLxZzBf8oPMnvFOnvJXi7OuMaogFVS8woB5Bx1lA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-EaOR+o1iGTbmBBEauwSqwmNITJYcDJBskFBY4D/exLs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-DeTeg5ZCCacekWl8uYAQEHaa5LghEgPQQPrKWdc+U8c=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-nCYTpfxGTTSoBbMB4/ircQGVa4/F/PjimOyqBNobyZU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-BwQM70cZTsdAirsP7jMfsPS50QJNhFq/6EXr79GkU10=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-yeAMJ3yNfJr4xUKKi0cwEMpefOHtFMckk6E0QbpdSvk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-LGn3JLzzZnBXx6vAhkd4iI5SPF8Orv0JuPjwzcOwSRA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-q9Aq+h92N5ZtvYkCg2UpQyhcGbj3VflX71QqLTNc73c=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-3Ag22BSL1dHLwEjixokKPjMymCrKcF1sSV76TOPxx+Q=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-UemgXzgl9sCHRu1Rjbvtng3T++GIhVtmNyDTEaw6jQ4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-T655ccfhN+r34FbE2z1YKfgXvwEO95eGUKFUCepMnWQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-5kboikzg1tJ14tCmfThWHKc17i8RpVzb50Awu4OJsdE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-NepEwFFRGIYdqtfSUbOArQYR1o7tY5i3eWmB8LQmI98=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-Cp7NwP0dt5ige7UupSeTqZq4vsXrzEAQoCHSiuwceC4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "1.0.1060"
+  },
+  "osx-ptb": {
+    "distro": {
+      "hash": "sha256-nVTzSXXX8VoPghGhI8ufrbbnHq/NWv+ckbgGGdcLM0U=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-as+6qwdLu8hY+0Alw4DZJwrCu+qNkWzhZgVB2kNZGuw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-72zJAius1qC5znV7tKmyh3AYfwB6JWwWLltiWuqoXnM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-ERxdV5RdjNvJvdUudzrUl0m1s8SsnJRZoa0xRXkQZv8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-Qr8/skJUytPIrRpI0OXMsxss5RHgnmWYYE4tJEmrck8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-n95pUQlCZCT/x4La5cvZ1pJI2sWm2H/N/yA2aKLtdSs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-QHyXNZS2LzjS/04zVULC1KyT3OUK23/exutYKNPwwaU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-2LYnSHLcaeuzsp5dvtugr9P67SIPB3uNkH7x9JUm5ww=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-skgjtqIjeQ68NZrHjx0y1e4xjPp/Gk9mmhsTwVCxZuA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-Upp9oYfXH80xW9Bj/aBnRUb3mbRL06wQ1zhRAnFB+wI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-2HHFQ+y+n05HkaBn9uOWkJw8yKSR/QdTzsE/ktkpX/g=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-zdVOlZ7OypaRV+CC5UkxPxPMU/PHteJzJKT1KV0jtxM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-BI13grtmgw6b9JskaDKEMDj9+XeKgPwjZ4yrQrMrq10=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-JWoAbRZDN53FhZYCHLnTd7btgMWx+vYrhKGUhVHkuwI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-IOXNO5lFUSnLL/FouoS/JJebIGSxE6H/w1sUgZ6dlmk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-22KeolyxX/+EDdoxrSE8omKSnv1988BcD5sWhdkhYuM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.275"
+  },
+  "osx-stable": {
+    "distro": {
+      "hash": "sha256-JWCfxcbH/kptCzLjO2fwz7IOZktKICQ9cdAxdtipuQA=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/full.distro"
+    },
+    "kind": "distro",
+    "modules": {
+      "discord_cloudsync": {
+        "hash": "sha256-7mlpypBBV0ohcSQj+vWsVTiqwpjxGQbKh30/oii2ySE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_cloudsync/1/full.distro",
+        "version": 1
+      },
+      "discord_desktop_core": {
+        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_desktop_core/1/full.distro",
+        "version": 1
+      },
+      "discord_dispatch": {
+        "hash": "sha256-0/bgFhgraFFy9e8G5sGmc2Pr/0Hru2aPARKvdF2YtTs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_dispatch/1/full.distro",
+        "version": 1
+      },
+      "discord_erlpack": {
+        "hash": "sha256-ADUQxZ4ch41hL8N/yS/bCnX2OwiJjeN175ELr+Ar0yU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_erlpack/1/full.distro",
+        "version": 1
+      },
+      "discord_game_utils": {
+        "hash": "sha256-Qy427KtInct3oDkD/lgoaKWSvFqyvhfV0erbc0vjUjU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_game_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_intents": {
+        "hash": "sha256-pgOHqg2qMtHBSWlpZCyWBGWXOXSpwby9UrFI2uKiOYA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_intents/1/full.distro",
+        "version": 1
+      },
+      "discord_krisp": {
+        "hash": "sha256-lSrq5MkJVPViIFNn79takW4oAbClp+PQ7IrRwBptSss=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_krisp/1/full.distro",
+        "version": 1
+      },
+      "discord_modules": {
+        "hash": "sha256-yvO1VCsbymRVGbrPtnK2JliN6HauHML33+6MfRdwWMs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_modules/1/full.distro",
+        "version": 1
+      },
+      "discord_ndi": {
+        "hash": "sha256-Hoc0wzvKgU8zSVydYCXoJBx+ziSUm0cm9dTRVpNmqYI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_ndi/1/full.distro",
+        "version": 1
+      },
+      "discord_notifications": {
+        "hash": "sha256-Iu4w6ktwM6eBHO+qFd/pvRiNXh353pJzbyULg1RemEQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_notifications/1/full.distro",
+        "version": 1
+      },
+      "discord_rpc": {
+        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_rpc/1/full.distro",
+        "version": 1
+      },
+      "discord_spellcheck": {
+        "hash": "sha256-lGJqXkm+yTCzvOfct8tm7N27ghiMjLTc5qjJ2s7E8Pk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_spellcheck/1/full.distro",
+        "version": 1
+      },
+      "discord_sysimg": {
+        "hash": "sha256-RD75QP+goryGiNaduOMKdGtO4BEp8EsGVBZpIuUnvhQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_sysimg/1/full.distro",
+        "version": 1
+      },
+      "discord_utils": {
+        "hash": "sha256-MPpZ0risIORXwJ6JWsSAhm50eKA50I1zsCz4oR5JX8E=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_utils/1/full.distro",
+        "version": 1
+      },
+      "discord_voice": {
+        "hash": "sha256-M3Ytn+KB4ASrwlIcSqu0scjtpDvDo02QWflkLEckQjg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_voice/1/full.distro",
+        "version": 1
+      },
+      "discord_webauthn": {
+        "hash": "sha256-WLVF4OOhV7JRPclX2/IgrJH7gwjrc1h0W8H+O+lowVI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_webauthn/1/full.distro",
+        "version": 1
+      },
+      "discord_zstd": {
+        "hash": "sha256-lngKu3qaa5j0xiRkQEfHBioirfw0ApoZqp0VDbYVM58=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_zstd/1/full.distro",
+        "version": 1
+      }
+    },
+    "version": "0.0.426"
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
index 3c11e52daa10..000000000000
--- a/pkgs/by-name/di/discord/sources.json
+++ /dev/null
@@ -1,702 +0,0 @@
-{
-  "linux-canary": {
-    "distro": {
-      "hash": "sha256-uzTAVqVbxFyskGfFPXrYHSWDDW3sFFbbbJM6zQou10A=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-jbWqZh9BsP0TN9DVtZVkmLSyBXUvt3TvKoEPvt+eUiA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-AEdXq6aXdmjIIxF5ZHoIhYxqI19nmoKpOxqyAIEw5hE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-TzULoM8+PSZSGKZh2aMyJG+QLlbHYRb0VRE4B2zt62o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-x6UxdFtOJ8NHXAkQFetgzjHg1M6gREVXvhX+09w/rEc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-MDuE22C1zcwU8JuL4prM58JQ24fRd3AdrUOahYyhskA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-6ytMdpTgz1FbZD1I/rBPBxDzplMiOrEoP+BrVrY+CNg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-zJ4j9cex854rf/UEQ633BdGmVD4ikeUrZJs4ndnzUFg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-RRgxRRp79l1VJ1aWVOTsH1KiZyFg/M+/NFi2OJB7/V0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-/rflH3SPDApTgJezgeMbeOBo2fctXQjE9HLYU3dLdX0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-yu6joEY97DrN9xtem788/O8hh4khK7yJCrjSWQd2hjo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-HVgedMFpnQiuyXX+WqyKmsyrpPMqhsUfkTLv+OtR+Rc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_utils/3/full.distro",
-        "version": 3
-      },
-      "discord_voice": {
-        "hash": "sha256-sfP48ve6Ig06+btc4RLk8smPp63mH6MgCZzfkAMDU/o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-1v9RQJukEX2pFZkZd3kcFOFyQ4rgODM4cvO9IaTrYww=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2553/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.2553"
-  },
-  "linux-development": {
-    "distro": {
-      "hash": "sha256-mNqNO+l7F0dKFdSoXw9hYfBqQlUz9Fad10J3pB4RZrU=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-3NLEodPaxdJW4vx+9g2EFIhL7WSU1lIRVpqU3N3rhz8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-zWxIjrkHxhV2G/iT1sM3WuiQZ7Ks4MzmhMgd+ILshvw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-UBEscWUY9mYwXZeapQMSHBCMqpBhXw3ppA3MePCAX4Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-82WuPSbbENn9wV3Kj9jgzbcI+DU0GAFH83+oqJe9Fhg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-MFYKBtY3T51CydwoXptKVRQRWgiPD3xC57oWkDoFVtU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-B/5juNjSJToB8CveM0ehz4bdHAOd7MO+irwxvY39Pm0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-jcHsEX+Uo1SfAPmqVquSuHZ/FgGge47TitANV7opOd4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-5A6UTBp7sIev1Jr81D1uK3o5yr6/H4cHKaeNhpfjx1A=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-TQSlW0lehvKCV1uP2lYeFvvS5DJShlm/NuGkuUWjNoc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-8iVGitbdybR7tGrRj/Ud7ZXUfvAgGlHtJHwws8prTpU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-Q73+aD7D4VNUZ1CguoZjR7xPrYogzLPLo80QdyzILjw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-9fXXbhIsd+NWVry2nZGe2s/3JVp2F43oKpBV0QL+IvM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-3X/zNd7+qVh9ZKo+MhYQXS/ITy3ZzHZEe69v05laQ3Q=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1041/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.1041"
-  },
-  "linux-ptb": {
-    "distro": {
-      "hash": "sha256-SW9ZhTymarBXnlDO81IDv2tQ/x7+sN7yIgPHaqwT18Q=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-9YkpeZBOkQRMrWK8DHl8RHXyfx6QmmXSsdL9tOR6kcc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-QmXRI7nbQQA/C/L8u/iyr1WM26oDKbycYyugfIkmdow=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-ywfLUSGdNnO9UQfdCKa4ZFyMIl5B+ZQhZAePHJQnzzU=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.231/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.231"
-  },
-  "linux-stable": {
-    "distro": {
-      "hash": "sha256-j2vRAbyDDid/SW7y0PVBHRa5PaT7e520ZF8YPQotpq8=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-JN+S0fLhjbVxvu7zjty0Q8Ye+wYE2zWBbzQTmO7XLqM=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-Ccg7EKVH7svObyNZ4Eu69EGyG13uXjIhA1/HLfzr2BA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-8Z/TDpHTH4lsAW9/FVDCDnWCEzWBZXGRJUam4CIek2c=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-fBOoSbWuUCcOn2FAKCE+w+nq+4zTrMiFw7hXff/Clj0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-0K9tD+B/2ccP5exX2rGx8B3xNIgN+POC/nnDrHUQUIo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-apr/16vbWoTOeLQqEPEFwdnm3eYNtUKw8/cZGKAXHg4=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-XxG1msLkQNix3n38BtQ/NMxX6i4/wvT1eBj0tM4nAJw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-ce9eed+yDEUV7S4WL9jW2DxEA7X3AVx0nM9R/BthrFw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-4YDM+wQut/RBMhkhxdxmsninQJRW3lfpD/jt1I0DE8s=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-E2VMwVyloPqN+qysMwiE+1oN4uDtNZUVAhMItTbgwbw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-aajR02nNaZrAIzu+1KLZZ8rnWzjxhUnw2JOSlbZF9h8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-I097rVJFaZxh7hEV2/LzWApJcLeSFSMgi1eYSxU7OCo=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-gyR0kXb24rnlP2d4MDsquH/maDsom6iFFflRcGyRkic=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.173/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.173"
-  },
-  "osx-canary": {
-    "distro": {
-      "hash": "sha256-afOZKppiuNHqs7eDnTk6GLyQ13g2OUzErNRFeSGRTDQ=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-Nq26xDqqrs82i5Om4mk0LMH8RVVRq1MsJlqFx07hq7c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-T8vEIeebdgcXG3Gt0PlcRtRkC8SfcYL0D71u/aUD8aU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-6LFE+Xp4EXTKx+TZquzG/Nq3WREXunfa2/4BusSGeyA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-r0AgGnhRCtS42wvrC6XcRA3uar2N8szeLI77q+3opPA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-0B4NI5NY6jbLwIJQ6KoIKGM4sPjThLd7aTnjTK9uuS8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-iRnK1S4ASWznXDRkNZjHqB4B8NexTjsxP7+0a+arQ9k=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-CmONDmxnhzB7bk2Dg31QN0Nw3g4nQeK06rpLB4MdgQU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-AT6yfUGKeHOKyCLAk8jjw5MK0OwfxTXokgEjI8P3Qbs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-gn73Z94EYf97yTlMAY6G7VyYRwY3FzLFMCSoRgykTos=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-vYMg1iRkL5LTN3OhykXtZdC4HjDDwz6kqrjEinonpJ8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-K03NooaSD92O98O3uU2Cw1CBjZ+yBT/uKar66VxHE2s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-E9AU1N2JeZcLw6hD3Gd9xzpbfwDa4UfWGQMAQVWW1Wk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-4FHzxTkOk/OAMuTO8fHB9wfsbgkkAfIhKIhQBW7Doqc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-jnn1tKm3e4bW/9HX/sErxq0EXJEVpYycJTl/F9kLUto=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_utils/3/full.distro",
-        "version": 3
-      },
-      "discord_voice": {
-        "hash": "sha256-bFLsamCKxtK6Ikbch91Rlxto9kFBLhpKZOCBG3Pcw0o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-jRfftXJ1JkQQvAZBAwyUnVhYMZZr+sFg4CDxRlNt7io=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-0s6vHCL7j79YkOMae5FOs0isuFEK9neFFEWfeKUKJF8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1634/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.1634"
-  },
-  "osx-development": {
-    "distro": {
-      "hash": "sha256-qDM1xkDv7RXWGn6kquoApqI0HZhIaATcwINeUlaC0kg=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-zMyT52qnme7SN//afB6flPCIRUhXXDmMYKC+rEWP1Ik=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-uEH0LnZeCeGQJL37k+b95QaMgDobh+02KRhu0i+C5Nk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-K2/Ifm1z9PdvXqe8nUBO5AVtd0LxOQ0hZCeXEkemqzE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-5VEGLxZzBf8oPMnvFOnvJXi7OuMaogFVS8woB5Bx1lA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-EaOR+o1iGTbmBBEauwSqwmNITJYcDJBskFBY4D/exLs=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-DeTeg5ZCCacekWl8uYAQEHaa5LghEgPQQPrKWdc+U8c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-nCYTpfxGTTSoBbMB4/ircQGVa4/F/PjimOyqBNobyZU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-BwQM70cZTsdAirsP7jMfsPS50QJNhFq/6EXr79GkU10=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-yeAMJ3yNfJr4xUKKi0cwEMpefOHtFMckk6E0QbpdSvk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-LGn3JLzzZnBXx6vAhkd4iI5SPF8Orv0JuPjwzcOwSRA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-q9Aq+h92N5ZtvYkCg2UpQyhcGbj3VflX71QqLTNc73c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-3Ag22BSL1dHLwEjixokKPjMymCrKcF1sSV76TOPxx+Q=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-UemgXzgl9sCHRu1Rjbvtng3T++GIhVtmNyDTEaw6jQ4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-T655ccfhN+r34FbE2z1YKfgXvwEO95eGUKFUCepMnWQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-5kboikzg1tJ14tCmfThWHKc17i8RpVzb50Awu4OJsdE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-NepEwFFRGIYdqtfSUbOArQYR1o7tY5i3eWmB8LQmI98=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-Cp7NwP0dt5ige7UupSeTqZq4vsXrzEAQoCHSiuwceC4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1060/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "1.0.1060"
-  },
-  "osx-ptb": {
-    "distro": {
-      "hash": "sha256-nVTzSXXX8VoPghGhI8ufrbbnHq/NWv+ckbgGGdcLM0U=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-as+6qwdLu8hY+0Alw4DZJwrCu+qNkWzhZgVB2kNZGuw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-72zJAius1qC5znV7tKmyh3AYfwB6JWwWLltiWuqoXnM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-ERxdV5RdjNvJvdUudzrUl0m1s8SsnJRZoa0xRXkQZv8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-Qr8/skJUytPIrRpI0OXMsxss5RHgnmWYYE4tJEmrck8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-n95pUQlCZCT/x4La5cvZ1pJI2sWm2H/N/yA2aKLtdSs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-QHyXNZS2LzjS/04zVULC1KyT3OUK23/exutYKNPwwaU=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-2LYnSHLcaeuzsp5dvtugr9P67SIPB3uNkH7x9JUm5ww=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-skgjtqIjeQ68NZrHjx0y1e4xjPp/Gk9mmhsTwVCxZuA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-Upp9oYfXH80xW9Bj/aBnRUb3mbRL06wQ1zhRAnFB+wI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-2HHFQ+y+n05HkaBn9uOWkJw8yKSR/QdTzsE/ktkpX/g=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-zdVOlZ7OypaRV+CC5UkxPxPMU/PHteJzJKT1KV0jtxM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-BI13grtmgw6b9JskaDKEMDj9+XeKgPwjZ4yrQrMrq10=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-JWoAbRZDN53FhZYCHLnTd7btgMWx+vYrhKGUhVHkuwI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-IOXNO5lFUSnLL/FouoS/JJebIGSxE6H/w1sUgZ6dlmk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-22KeolyxX/+EDdoxrSE8omKSnv1988BcD5sWhdkhYuM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.275/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.275"
-  },
-  "osx-stable": {
-    "distro": {
-      "hash": "sha256-JWCfxcbH/kptCzLjO2fwz7IOZktKICQ9cdAxdtipuQA=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/full.distro"
-    },
-    "kind": "distro",
-    "modules": {
-      "discord_cloudsync": {
-        "hash": "sha256-7mlpypBBV0ohcSQj+vWsVTiqwpjxGQbKh30/oii2ySE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_cloudsync/1/full.distro",
-        "version": 1
-      },
-      "discord_desktop_core": {
-        "hash": "sha256-14L1hbzUMfhGxdo4xmQdK+TJOplbwCcF4xrxjYCcV5E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_desktop_core/1/full.distro",
-        "version": 1
-      },
-      "discord_dispatch": {
-        "hash": "sha256-0/bgFhgraFFy9e8G5sGmc2Pr/0Hru2aPARKvdF2YtTs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_dispatch/1/full.distro",
-        "version": 1
-      },
-      "discord_erlpack": {
-        "hash": "sha256-ADUQxZ4ch41hL8N/yS/bCnX2OwiJjeN175ELr+Ar0yU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_erlpack/1/full.distro",
-        "version": 1
-      },
-      "discord_game_utils": {
-        "hash": "sha256-Qy427KtInct3oDkD/lgoaKWSvFqyvhfV0erbc0vjUjU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_game_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_intents": {
-        "hash": "sha256-pgOHqg2qMtHBSWlpZCyWBGWXOXSpwby9UrFI2uKiOYA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_intents/1/full.distro",
-        "version": 1
-      },
-      "discord_krisp": {
-        "hash": "sha256-lSrq5MkJVPViIFNn79takW4oAbClp+PQ7IrRwBptSss=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_krisp/1/full.distro",
-        "version": 1
-      },
-      "discord_modules": {
-        "hash": "sha256-yvO1VCsbymRVGbrPtnK2JliN6HauHML33+6MfRdwWMs=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_modules/1/full.distro",
-        "version": 1
-      },
-      "discord_ndi": {
-        "hash": "sha256-Hoc0wzvKgU8zSVydYCXoJBx+ziSUm0cm9dTRVpNmqYI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_ndi/1/full.distro",
-        "version": 1
-      },
-      "discord_notifications": {
-        "hash": "sha256-Iu4w6ktwM6eBHO+qFd/pvRiNXh353pJzbyULg1RemEQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_notifications/1/full.distro",
-        "version": 1
-      },
-      "discord_rpc": {
-        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_rpc/1/full.distro",
-        "version": 1
-      },
-      "discord_spellcheck": {
-        "hash": "sha256-lGJqXkm+yTCzvOfct8tm7N27ghiMjLTc5qjJ2s7E8Pk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_spellcheck/1/full.distro",
-        "version": 1
-      },
-      "discord_sysimg": {
-        "hash": "sha256-RD75QP+goryGiNaduOMKdGtO4BEp8EsGVBZpIuUnvhQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_sysimg/1/full.distro",
-        "version": 1
-      },
-      "discord_utils": {
-        "hash": "sha256-MPpZ0risIORXwJ6JWsSAhm50eKA50I1zsCz4oR5JX8E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_utils/1/full.distro",
-        "version": 1
-      },
-      "discord_voice": {
-        "hash": "sha256-M3Ytn+KB4ASrwlIcSqu0scjtpDvDo02QWflkLEckQjg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_voice/1/full.distro",
-        "version": 1
-      },
-      "discord_webauthn": {
-        "hash": "sha256-WLVF4OOhV7JRPclX2/IgrJH7gwjrc1h0W8H+O+lowVI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_webauthn/1/full.distro",
-        "version": 1
-      },
-      "discord_zstd": {
-        "hash": "sha256-lngKu3qaa5j0xiRkQEfHBioirfw0ApoZqp0VDbYVM58=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.426/discord_zstd/1/full.distro",
-        "version": 1
-      }
-    },
-    "version": "0.0.426"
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
