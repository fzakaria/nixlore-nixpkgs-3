From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion-desktop: (linux) init at 7.49.0
Date: Thu, 24 Dec 2026 10:55:45 +0000
Message-ID: <606855.patch.3555466851a9@nixpkgs.nixlore.dev>
In-Reply-To: <606855@nixpkgs.nixlore.dev>
References: <606855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606855/commits/3555466851a9275eff2589a4300305df065217c9
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Phani Rithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/no/notion-app/package.nix        |  43 ----
 pkgs/by-name/no/notion-app/source.json        |   5 -
 .../no/notion-app/update/jsconfig.json        |   9 -
 pkgs/by-name/no/notion-app/update/update.mjs  |  77 -------
 .../no/notion-desktop/darwin/package.nix      |  47 +++++
 .../no/notion-desktop/darwin/source.json      |   5 +
 .../no/notion-desktop/linux/package.nix       | 190 ++++++++++++++++++
 .../no/notion-desktop/linux/source.json       |  13 ++
 pkgs/by-name/no/notion-desktop/package.nix    |  16 ++
 .../no/notion-desktop/update/jsconfig.json    |   9 +
 .../no/notion-desktop/update/update.mjs       | 177 ++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 12 files changed, 458 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/by-name/no/notion-app/package.nix
 delete mode 100644 pkgs/by-name/no/notion-app/source.json
 delete mode 100644 pkgs/by-name/no/notion-app/update/jsconfig.json
 delete mode 100755 pkgs/by-name/no/notion-app/update/update.mjs
 create mode 100644 pkgs/by-name/no/notion-desktop/darwin/package.nix
 create mode 100644 pkgs/by-name/no/notion-desktop/darwin/source.json
 create mode 100644 pkgs/by-name/no/notion-desktop/linux/package.nix
 create mode 100644 pkgs/by-name/no/notion-desktop/linux/source.json
 create mode 100644 pkgs/by-name/no/notion-desktop/package.nix
 create mode 100644 pkgs/by-name/no/notion-desktop/update/jsconfig.json
 create mode 100755 pkgs/by-name/no/notion-desktop/update/update.mjs

diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
deleted file mode 100644
index 534951d6dff9..000000000000
--- a/pkgs/by-name/no/notion-app/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  unzip,
-}:
-let
-  info = lib.importJSON ./source.json;
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "notion-app";
-  version = info.version;
-
-  src = fetchurl { inherit (info) url hash; };
-
-  sourceRoot = ".";
-  nativeBuildInputs = [ unzip ];
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Notion.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update/update.mjs;
-
-  meta = {
-    description = "App to write, plan, collaborate, and get organised";
-    homepage = "https://www.notion.so/";
-    license = lib.licenses.unfree;
-    mainDarwinApp = "Notion.app";
-    maintainers = with lib.maintainers; [
-      xiaoxiangmoe
-      pradyuman
-    ];
-    platforms = [
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/no/notion-app/source.json b/pkgs/by-name/no/notion-app/source.json
deleted file mode 100644
index 6216a47fc619..000000000000
--- a/pkgs/by-name/no/notion-app/source.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "7.42.3",
-  "url": "https://desktop-release.notion-static.com/Notion-arm64-7.42.3.zip",
-  "hash": "sha512-7UUQq3pMOiTyyiwN0eNIT0L5Yoo+J3DZ1ZMm+IX6vA6n0DtiEYG3iZcQy7lB4PeMghc4VJZdQcrJvX04z61w9Q=="
-}
diff --git a/pkgs/by-name/no/notion-app/update/jsconfig.json b/pkgs/by-name/no/notion-app/update/jsconfig.json
deleted file mode 100644
index 347a07fb3e23..000000000000
--- a/pkgs/by-name/no/notion-app/update/jsconfig.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "compilerOptions": {
-    "allowJs": true,
-    "checkJs": true,
-    "module": "NodeNext",
-    "noEmit": true,
-    "strict": true
-  }
-}
diff --git a/pkgs/by-name/no/notion-app/update/update.mjs b/pkgs/by-name/no/notion-app/update/update.mjs
deleted file mode 100755
index c6a7e3e4baf9..000000000000
--- a/pkgs/by-name/no/notion-app/update/update.mjs
+++ /dev/null
@@ -1,77 +0,0 @@
-#!/usr/bin/env nix-shell
-/*
-#!nix-shell -i node --pure --packages cacert nodejs yq-go
-*/
-import * as assert from "node:assert/strict";
-import * as child_process from "node:child_process";
-import * as fsPromises from "node:fs/promises";
-import * as path from "node:path";
-
-const __dirname = import.meta.dirname;
-
-/** @typedef {{
-  version: string;
-  path: `${string}.zip`;
-  sha512: string;
-  releaseDate: string;
-  files: Array<{ url: string; sha512: string; size: number }>;
-}} LiveCheckInfo */
-
-/** @typedef {{
-  version: string;
-  url: string;
-  hash: `sha512-${string}`;
-}} Info */
-
-const BASE_URL = "https://desktop-release.notion-static.com/";
-/**
- *
- * @param {"arm64-mac.yml"} liveCheckFile
- * @returns {Promise<Info>}
- */
-async function getInfo(liveCheckFile) {
-  const url = /** @type {const} */ (`${BASE_URL}${liveCheckFile}`);
-  const response = await fetch(url);
-  assert.ok(response.ok, `Failed to fetch ${url}`);
-  /** @type {LiveCheckInfo} */
-  const { version, path, sha512 } = JSON.parse(
-    child_process
-      .execSync(`yq eval --output-format=json`, {
-        input: Buffer.from(await response.arrayBuffer()),
-      })
-      .toString()
-  );
-  assert.ok(version, "version is required");
-  assert.ok(path, "path is required");
-  assert.ok(sha512, "sha512 is required");
-  return {
-    version,
-    url: BASE_URL + path,
-    hash: `sha512-${sha512}`,
-  };
-}
-
-async function main() {
-  const filePath = path.join(__dirname, "../source.json");
-  /** @type {Info} */
-  const oldInfo = JSON.parse(
-    await fsPromises.readFile(filePath, { encoding: "utf-8" })
-  );
-  /** @type {Info} */
-  const info = await getInfo("arm64-mac.yml");
-  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
-    console.log("[update] No updates found");
-    return;
-  }
-  console.log(
-    `[update] Updating Notion ${oldInfo.version} -> ${info.version}`
-  );
-  await fsPromises.writeFile(
-    filePath,
-    JSON.stringify(info, null, 2) + "\n",
-    "utf-8"
-  );
-  console.log("[update] Updating Notion complete");
-}
-
-main();
diff --git a/pkgs/by-name/no/notion-desktop/darwin/package.nix b/pkgs/by-name/no/notion-desktop/darwin/package.nix
new file mode 100644
index 000000000000..665d4b4b3f19
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/darwin/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+let
+  info = lib.importJSON ./source.json;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "notion-desktop";
+  version = info.version;
+
+  src = fetchurl { inherit (info) url sha512; };
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ unzip ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Notion.app $out/Applications/.
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = {
+    command = [ ../update/update.mjs ];
+    supportedFeatures = [ "commit" ];
+  };
+
+  meta = {
+    description = "App to write, plan, collaborate, and get organised";
+    homepage = "https://www.notion.so/";
+    downloadPage = "https://www.notion.com/desktop";
+    license = lib.licenses.unfree;
+    mainDarwinApp = "Notion.app";
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      pradyuman
+    ];
+    platforms = [
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/no/notion-desktop/darwin/source.json b/pkgs/by-name/no/notion-desktop/darwin/source.json
new file mode 100644
index 000000000000..34b88a0a9f40
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/darwin/source.json
@@ -0,0 +1,5 @@
+{
+  "version": "7.42.3",
+  "url": "https://desktop-release.notion-static.com/Notion-arm64-7.42.3.zip",
+  "sha512": "7UUQq3pMOiTyyiwN0eNIT0L5Yoo+J3DZ1ZMm+IX6vA6n0DtiEYG3iZcQy7lB4PeMghc4VJZdQcrJvX04z61w9Q=="
+}
diff --git a/pkgs/by-name/no/notion-desktop/linux/package.nix b/pkgs/by-name/no/notion-desktop/linux/package.nix
new file mode 100644
index 000000000000..635ea6a71941
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/linux/package.nix
@@ -0,0 +1,190 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  asar,
+  autoPatchelfHook,
+  jq,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gtk3,
+  libgbm,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  systemdLibs,
+  libGL,
+  libdbusmenu,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libxcursor,
+  pciutils,
+  speechd-minimal,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
+
+  commandLineArgs ? "",
+}:
+let
+  info = lib.importJSON ./source.json;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notion-desktop";
+  version = info.version;
+
+  # Official tarball published for the Flathub package; it contains the
+  # Flatpak application directory (`bin/`, `lib/`, `share/`).
+  src = fetchurl (
+    info.architectures.${stdenvNoCC.hostPlatform.parsed.cpu.name}
+      or (throw "notion-desktop is not supported on ${stdenvNoCC.hostPlatform.system}")
+  );
+
+  sourceRoot = ".";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook
+    jq
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    pipewire
+    stdenv.cc.cc.lib
+    systemdLibs
+  ];
+
+  # Appended to executable RUNPATHs by autoPatchelfHook for dlopen()'d libraries
+  runtimeDependencies = map lib.getLib [
+    alsa-lib # audio_proxy
+    libGL
+    libdbusmenu
+    libnotify
+    libpulseaudio
+    libsecret
+    libxcursor
+    pciutils
+    pipewire
+    speechd-minimal
+    vulkan-loader
+    wayland
+  ];
+
+  dontStrip = true;
+  # Run autoPatchelf manually in postFixup so the extra RUNPATH added to
+  # progress_bar.node below is not overwritten by autoPatchelfPostFixup.
+  dontAutoPatchelf = true;
+  # The wrapper is created in postFixup to add the Wayland flags.
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -a lib/com.notion.app.desktop.notion $out/lib/.
+    cp -a share $out/.
+
+    # Outside Flatpak, Electron derives CHROME_DESKTOP from productName when
+    # desktopName is unset, so registering notion:// fails to find the shipped
+    # com.notion.app.desktop.notion.desktop.
+    # TODO: remove once https://github.com/flathub/com.notion.app.desktop.notion/issues/2 ships.
+    asar extract $out/lib/com.notion.app.desktop.notion/resources/app.asar app-asar
+    jq '.desktopName = "com.notion.app.desktop.notion.desktop"' app-asar/package.json > app-asar/package.json.tmp
+    mv app-asar/package.json.tmp app-asar/package.json
+    asar pack app-asar $out/lib/com.notion.app.desktop.notion/resources/app.asar --unpack "*.node"
+
+    # Nix store paths cannot be setuid; Chromium uses the user namespace sandbox.
+    rm $out/lib/com.notion.app.desktop.notion/chrome-sandbox
+
+    # Replace the bundled vulkan-loader, as done for `electron`, so that
+    # /run/opengl-driver ICDs are discovered on NixOS.
+    ln -sf ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 $out/lib/com.notion.app.desktop.notion/libvulkan.so.1
+
+    substituteInPlace $out/share/applications/com.notion.app.desktop.notion.desktop \
+      --replace-fail 'Exec=electron-wrapper %u' $'Exec=notion-desktop %u\nStartupWMClass=notion'
+
+    runHook postInstall
+  '';
+
+  # wrapGAppsHook3 provides makeBinaryWrapper, which cannot expand the shell
+  # variables in --add-flags, hence makeShellWrapper.
+  postFixup = ''
+    autoPatchelf -- "$out"
+
+    # Shared libraries do not get runtimeDependencies; progress_bar.node
+    # dlopen()s libwayland-client.so.0 and libwayland-egl.so.1.
+    patchelf --add-rpath "${lib.getLib wayland}/lib" \
+      "$out/lib/com.notion.app.desktop.notion/resources/app.asar.unpacked/node_modules/@notionhq/desktop-native-ui/progress_bar.node"
+
+    makeShellWrapper $out/lib/com.notion.app.desktop.notion/Notion $out/bin/notion-desktop \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
+  '';
+
+  passthru.updateScript = {
+    command = [ ../update/update.mjs ];
+    supportedFeatures = [ "commit" ];
+  };
+
+  meta = {
+    description = "App to write, plan, collaborate, and get organised";
+    homepage = "https://www.notion.so/";
+    downloadPage = "https://www.notion.com/desktop";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      phanirithvij
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "notion-desktop";
+  };
+})
diff --git a/pkgs/by-name/no/notion-desktop/linux/source.json b/pkgs/by-name/no/notion-desktop/linux/source.json
new file mode 100644
index 000000000000..0e9508ff54da
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/linux/source.json
@@ -0,0 +1,13 @@
+{
+  "version": "7.49.0",
+  "architectures": {
+    "x86_64": {
+      "url": "https://app.linux-packages.notion.com/flathub/7.49.0/notion-desktop-7.49.0-linux-x86_64-20f1aa554f5a.tar.gz",
+      "sha256": "20f1aa554f5a67e43af5be0f3557babfa8f6828447d408875ff78e34d231bb90"
+    },
+    "aarch64": {
+      "url": "https://app.linux-packages.notion.com/flathub/7.49.0/notion-desktop-7.49.0-linux-aarch64-9a776f184a30.tar.gz",
+      "sha256": "9a776f184a306141d60a447905d0678e314411fc1d4b7dd6b3ad792a9f353b98"
+    }
+  }
+}
diff --git a/pkgs/by-name/no/notion-desktop/package.nix b/pkgs/by-name/no/notion-desktop/package.nix
new file mode 100644
index 000000000000..f976939ee4fa
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/package.nix
@@ -0,0 +1,16 @@
+{
+  stdenvNoCC,
+  callPackage,
+  # Linux exclusive
+  commandLineArgs ? "",
+  ...
+}@args:
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin/package.nix (
+    removeAttrs args [
+      "callPackage"
+      "commandLineArgs"
+    ]
+  )
+else
+  callPackage ./linux/package.nix (removeAttrs args [ "callPackage" ])
diff --git a/pkgs/by-name/no/notion-desktop/update/jsconfig.json b/pkgs/by-name/no/notion-desktop/update/jsconfig.json
new file mode 100644
index 000000000000..347a07fb3e23
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/update/jsconfig.json
@@ -0,0 +1,9 @@
+{
+  "compilerOptions": {
+    "allowJs": true,
+    "checkJs": true,
+    "module": "NodeNext",
+    "noEmit": true,
+    "strict": true
+  }
+}
diff --git a/pkgs/by-name/no/notion-desktop/update/update.mjs b/pkgs/by-name/no/notion-desktop/update/update.mjs
new file mode 100755
index 000000000000..bc392e0da30f
--- /dev/null
+++ b/pkgs/by-name/no/notion-desktop/update/update.mjs
@@ -0,0 +1,177 @@
+#!/usr/bin/env nix
+/*
+#!nix shell --ignore-environment --keep-env-var UPDATE_NIX_ATTR_PATH .#cacert .#nodejs .#yq-go --command node
+*/
+import * as assert from "node:assert/strict";
+import * as child_process from "node:child_process";
+import * as fsPromises from "node:fs/promises";
+import * as path from "node:path";
+
+const __dirname = import.meta.dirname;
+const NIXPKGS_ROOT = path.resolve(__dirname, "../../../../..");
+const DARWIN_SOURCE_PATH = path.join(__dirname, "../darwin/source.json");
+const LINUX_SOURCE_PATH = path.join(__dirname, "../linux/source.json");
+const ATTR_PATH = process.env.UPDATE_NIX_ATTR_PATH || "notion-desktop";
+
+const DARWIN_RELEASE_URL =
+  "https://desktop-release.notion-static.com/arm64-mac.yml";
+const LINUX_RELEASE_URL =
+  "https://app.linux-packages.notion.com/flathub/latest.json";
+
+/** @typedef {{
+  version: string;
+  path: `${string}.zip`;
+  sha512: string;
+  releaseDate: string;
+  files: Array<{ url: string; sha512: string; size: number }>;
+}} DarwinRelease */
+
+/** @typedef {{
+  version: string;
+  url: string;
+  sha512: string;
+}} DarwinInfo */
+
+/** @typedef {{
+  version: string;
+  architectures: Record<string, { url: string; sha256: string }>;
+}} LinuxRelease */
+
+/** @typedef {{
+  attrPath: string;
+  oldVersion: string;
+  newVersion: string;
+  files: string[];
+  commitMessage: string;
+}} Change */
+
+/**
+ * @param {"darwin" | "linux"} platform
+ * @param {string} sourcePath
+ * @param {string} oldVersion
+ * @param {string} newVersion
+ * @returns {Change}
+ */
+function makeChange(platform, sourcePath, oldVersion, newVersion) {
+  console.error(`[update] ${platform}: ${oldVersion} -> ${newVersion}`);
+  return {
+    attrPath: ATTR_PATH,
+    oldVersion,
+    newVersion,
+    files: [path.relative(NIXPKGS_ROOT, sourcePath)],
+    commitMessage: `${ATTR_PATH}: (${platform}) ${oldVersion} -> ${newVersion}`,
+  };
+}
+
+/**
+ * @param {string} url
+ */
+async function fetchBuffer(url) {
+  const response = await fetch(url);
+  assert.ok(response.ok, `Failed to fetch ${url}: ${response.status}`);
+  return Buffer.from(await response.arrayBuffer());
+}
+
+/**
+ * @param {string} filePath
+ * @param {unknown} info
+ */
+async function writeJson(filePath, info) {
+  await fsPromises.writeFile(
+    filePath,
+    JSON.stringify(info, null, 2) + "\n",
+    "utf-8",
+  );
+}
+
+/**
+ * @returns {Promise<DarwinInfo>}
+ */
+async function getDarwinInfo() {
+  /** @type {DarwinRelease} */
+  const { version, path, sha512 } = JSON.parse(
+    child_process
+      .execFileSync("yq", ["eval", "--output-format=json"], {
+        input: await fetchBuffer(DARWIN_RELEASE_URL),
+      })
+      .toString(),
+  );
+  assert.ok(version, "version is required");
+  assert.ok(path, "path is required");
+  assert.ok(sha512, "sha512 is required");
+  return {
+    version,
+    url: new URL(path, DARWIN_RELEASE_URL).href,
+    sha512,
+  };
+}
+
+/**
+ * @returns {Promise<Change | null>}
+ */
+async function updateDarwin() {
+  /** @type {DarwinInfo} */
+  const oldInfo = JSON.parse(
+    await fsPromises.readFile(DARWIN_SOURCE_PATH, { encoding: "utf-8" }),
+  );
+  const info = await getDarwinInfo();
+  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
+    console.error(`[update] darwin: no updates found (${info.version})`);
+    return null;
+  }
+  await writeJson(DARWIN_SOURCE_PATH, info);
+  return makeChange(
+    "darwin",
+    DARWIN_SOURCE_PATH,
+    oldInfo.version,
+    info.version,
+  );
+}
+
+/**
+ * @returns {Promise<LinuxRelease>}
+ */
+async function getLinuxInfo() {
+  /** @type {LinuxRelease} */
+  const release = JSON.parse(
+    (await fetchBuffer(LINUX_RELEASE_URL)).toString("utf-8"),
+  );
+  assert.ok(release.version, "version is required");
+  assert.ok(release.architectures, "architectures is required");
+  for (const [arch, { url, sha256 }] of Object.entries(release.architectures)) {
+    assert.ok(url, `url is required for ${arch}`);
+    assert.match(sha256, /^[0-9a-f]{64}$/, `Invalid sha256 for ${arch}`);
+  }
+  return release;
+}
+
+/**
+ * @returns {Promise<Change | null>}
+ */
+async function updateLinux() {
+  /** @type {LinuxRelease} */
+  const oldInfo = JSON.parse(
+    await fsPromises.readFile(LINUX_SOURCE_PATH, { encoding: "utf-8" }),
+  );
+  const info = await getLinuxInfo();
+  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
+    console.error(`[update] linux: no updates found (${info.version})`);
+    return null;
+  }
+  await writeJson(LINUX_SOURCE_PATH, info);
+  return makeChange("linux", LINUX_SOURCE_PATH, oldInfo.version, info.version);
+}
+
+async function main() {
+  /** @type {Change[]} */
+  const changes = [];
+  for (const change of [await updateDarwin(), await updateLinux()]) {
+    if (change !== null) {
+      changes.push(change);
+    }
+  }
+  console.error("[update] Updating Notion complete");
+  console.log(JSON.stringify(changes));
+}
+
+main();
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce1271344839..94c4fd1c9d18 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2118,6 +2118,7 @@ mapAliases {
   notes-up = throw "'notes-up' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   notify-osd-customizable = throw "'notify-osd-customizable' has been removed as it was broken and unmaintained"; # Added 2026-04-17
   notify-sharp = throw "'notify-sharp' has been removed as it was unmaintained and depends on deprecated dbus-sharp versions"; # Added 2025-08-25
+  notion-app = warnAlias "'notion-app' has been renamed to 'notion-desktop'" notion-desktop; # Added 2026-12-24
   noto-fonts-emoji = throw "'noto-fonts-emoji' has been renamed to/replaced by 'noto-fonts-color-emoji'"; # Converted to throw 2025-10-27
   noto-fonts-extra = throw "'noto-fonts-extra' has been renamed to/replaced by 'noto-fonts'"; # Converted to throw 2025-10-27
   nrpl = throw "'nrpl' has been removed as it depends on pcre, which is deprecated"; # Added 2026-06-25
