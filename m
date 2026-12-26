From: "rebiz" <1296550727652610189+rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pake: init at 3.23.0
Date: Sat, 26 Dec 2026 18:10:48 +0000
Message-ID: <607716.patch.09f939e3a505@nixpkgs.nixlore.dev>
In-Reply-To: <607716@nixpkgs.nixlore.dev>
References: <607716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607716/commits/09f939e3a5051a3477807c8efa5ed3ba28ce66f7
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../pa/pake/fix-linux-runtime-env.patch       |  54 ++++
 .../fix-nix-build-workspace-and-cache.patch   |  69 +++++
 pkgs/by-name/pa/pake/package.nix              | 252 ++++++++++++++++++
 3 files changed, 375 insertions(+)
 create mode 100644 pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
 create mode 100644 pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
 create mode 100644 pkgs/by-name/pa/pake/package.nix

diff --git a/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch b/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
new file mode 100644
index 000000000000..b5159af12a0b
--- /dev/null
+++ b/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
@@ -0,0 +1,54 @@
+diff --git a/src-tauri/src/main.rs b/src-tauri/src/main.rs
+index d90487c..7bc3e9f 100644
+--- a/src-tauri/src/main.rs
++++ b/src-tauri/src/main.rs
+@@ -3,6 +3,49 @@
+     windows_subsystem = "windows"
+ )]
+ 
++#[cfg(target_os = "linux")]
++fn merge_env_paths(key: &str, additions: &str, prepend: bool) {
++    let existing = std::env::var(key).unwrap_or_default();
++    let existing_entries: Vec<&str> = existing.split(':').filter(|s| !s.is_empty()).collect();
++    let new_entries: Vec<&str> = additions
++        .split(':')
++        .filter(|s| !s.is_empty() && !existing_entries.contains(s))
++        .collect();
++
++    if new_entries.is_empty() {
++        return;
++    }
++
++    let combined: Vec<&str> = if prepend {
++        new_entries.into_iter().chain(existing_entries).collect()
++    } else {
++        existing_entries.into_iter().chain(new_entries).collect()
++    };
++    std::env::set_var(key, combined.join(":"));
++}
++
++#[cfg(target_os = "linux")]
++fn set_env_default(key: &str, value: &str) {
++    if std::env::var_os(key).is_none() {
++        std::env::set_var(key, value);
++    }
++}
++
+ fn main() {
++    #[cfg(target_os = "linux")]
++    {
++        merge_env_paths("GIO_EXTRA_MODULES", "@GIO_EXTRA_MODULES@", true);
++        merge_env_paths("GST_PLUGIN_SYSTEM_PATH_1_0", "@GST_PLUGIN_SYSTEM_PATH_1_0@", true);
++        // Preserve XDG default search paths before appending Nix store schema dirs.
++        set_env_default("XDG_DATA_DIRS", "/usr/local/share/:/usr/share/");
++        merge_env_paths("XDG_DATA_DIRS", "@GSETTINGS_SCHEMAS_PATH@", false);
++        set_env_default("GDK_PIXBUF_MODULE_FILE", "@GDK_PIXBUF_MODULE_FILE@");
++        set_env_default("WEBKIT_GST_ALLOWED_URI_PROTOCOLS", "asset");
++        set_env_default("__NV_DISABLE_EXPLICIT_SYNC", "1");
++        set_env_default(
++            "GST_PLUGIN_FEATURE_RANK",
++            "vaav1dec:NONE,vavp9dec:NONE,vah264dec:NONE,vah265dec:NONE,vavp8dec:NONE",
++        );
++    }
+     app_lib::run()
+ }
diff --git a/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch b/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
new file mode 100644
index 000000000000..42396c1914ff
--- /dev/null
+++ b/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
@@ -0,0 +1,69 @@
+diff --git a/bin/utils/build-workspace.ts b/bin/utils/build-workspace.ts
+index 1c9f995..f1a9b51 100644
+--- a/bin/utils/build-workspace.ts
++++ b/bin/utils/build-workspace.ts
+@@ -40,6 +40,19 @@ export function throwIfBuildCancelled(): void {
+   getBuildCancellationSignal()?.throwIfAborted();
+ }
+ 
++async function makeWritable(dir: string): Promise<void> {
++  const entries = await fs.readdir(dir, { withFileTypes: true });
++  for (const entry of entries) {
++    if (entry.isSymbolicLink()) continue;
++    const fullPath = path.join(dir, entry.name);
++    const stat = await fs.stat(fullPath);
++    await fs.chmod(fullPath, stat.mode | 0o200);
++    if (entry.isDirectory()) {
++      await makeWritable(fullPath);
++    }
++  }
++}
++
+ /** Copy only build inputs; cached or previously generated user content is not a template. */
+ export async function createBuildWorkspace(sourceDirectory: string) {
+   const directory = await fs.mkdtemp(path.join(os.tmpdir(), 'pake-build-'));
+@@ -76,6 +89,7 @@ export async function createBuildWorkspace(sourceDirectory: string) {
+         process.platform === 'win32' ? 'junction' : 'dir',
+       );
+     }
++    await makeWritable(directory);
+     return directory;
+   } catch (error) {
+     await fs.remove(directory);
+@@ -154,10 +168,19 @@ export async function acquireBuildCache(
+ 
+ export async function enterBuildWorkspace() {
+   const previousTarget = process.env.CARGO_TARGET_DIR;
+-  const targetDirectory = path.resolve(
+-    packageDirectory,
+-    previousTarget || 'src-tauri/target',
+-  );
++  let defaultTarget = path.resolve(packageDirectory, 'src-tauri/target');
++  try {
++    await fs.access(packageDirectory, fs.constants.W_OK);
++  } catch {
++    defaultTarget = path.join(
++      process.env.XDG_CACHE_HOME || path.join(os.homedir(), '.cache'),
++      'pake',
++      'target',
++    );
++  }
++  const targetDirectory = previousTarget
++    ? path.resolve(previousTarget)
++    : defaultTarget;
+   const directory = await createBuildWorkspace(packageDirectory);
+   let release: (() => Promise<void>) | undefined;
+   setBuildDirectory(directory);
+diff --git a/bin/utils/platform.ts b/bin/utils/platform.ts
+index 155a522..e44d7d5 100644
+--- a/bin/utils/platform.ts
++++ b/bin/utils/platform.ts
+@@ -97,5 +97,8 @@ export function detectLinuxPackageFamily(
+ // instead of a .deb their package manager cannot install. AppImage stays as a
+ // universal fallback in both cases.
+ export function getDefaultLinuxTargets(): string {
++  if (process.env.PAKE_DEFAULT_TARGETS) {
++    return process.env.PAKE_DEFAULT_TARGETS;
++  }
+   return detectLinuxPackageFamily() === 'rpm' ? 'rpm,appimage' : 'deb,appimage';
+ }
diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
new file mode 100644
index 000000000000..66f735e3ea22
--- /dev/null
+++ b/pkgs/by-name/pa/pake/package.nix
@@ -0,0 +1,252 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  procps,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+
+  withRust ? true,
+  cargo,
+  rustc,
+  pkg-config,
+  cargo-tauri,
+
+  at-spi2-core,
+  ayatana-ido,
+  cairo,
+  dbus,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gst_all_1,
+  gtk3,
+  harfbuzz,
+  libayatana-appindicator,
+  libayatana-indicator,
+  libdbusmenu-gtk3,
+  librsvg,
+  libsoup_3,
+  openssl,
+  pango,
+  pipewire,
+  webkitgtk_4_1,
+  xz,
+  zlib,
+
+  withDeb ? true,
+  withAppImage ? false,
+  withArch ? true,
+  binutils,
+  gnutar,
+  libarchive,
+  zstd,
+  withRpm ? false,
+  rpm,
+
+  extraPkgs ? [ ],
+  extraLibraries ? [ ],
+}:
+
+let
+  pnpm = pnpm_10;
+
+  defaultTargets = lib.concatStringsSep "," (
+    lib.optional withDeb "deb"
+    ++ lib.optional withAppImage "appimage"
+    ++ lib.optional withArch "zst"
+    ++ lib.optional withRpm "rpm"
+  );
+
+  gstPlugins = [
+    cargo-tauri.gst-plugin
+    gst_all_1.gstreamer.out
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-rs
+    pipewire
+  ];
+
+  gstPluginPath = lib.makeSearchPath "lib/gstreamer-1.0" gstPlugins;
+
+  gsettingsSchemasPath = lib.concatStringsSep ":" [
+    "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+    "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+  ];
+
+  allLibraries = [
+    at-spi2-core
+    ayatana-ido
+    cairo
+    dbus
+    gdk-pixbuf
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    harfbuzz
+    libayatana-appindicator
+    libayatana-indicator
+    libdbusmenu-gtk3
+    libsoup_3
+    openssl
+    pango
+    pipewire
+    webkitgtk_4_1
+    zlib
+  ]
+  ++ extraLibraries;
+
+  runtimeLibraryPath = lib.makeLibraryPath allLibraries;
+
+  runtimePath = lib.makeBinPath (
+    [
+      nodejs
+      pnpm
+      procps
+    ]
+    ++ lib.optionals withRust [
+      cargo
+      rustc
+      stdenv.cc
+      pkg-config
+    ]
+    ++ lib.optionals withArch [
+      binutils
+      gnutar
+      libarchive
+      xz
+      zstd
+    ]
+    ++ lib.optionals withRpm [
+      rpm
+    ]
+    ++ extraPkgs
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pake";
+  version = "3.23.0";
+
+  src = fetchFromGitHub {
+    owner = "tw93";
+    repo = "Pake";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-l0KxW7ciiAqHJF9dBSLCiBJ1yVaV8wNfHDzaVCv60yQ=";
+  };
+
+  patches = [
+    # Make copied build workspaces writable and fall back to XDG_CACHE_HOME
+    # when the package directory resides in the read-only Nix store.
+    ./fix-nix-build-workspace-and-cache.patch
+    # Inject Nix store paths and GTK/GStreamer/WebKitGTK defaults into compiled
+    # Linux binaries so generated apps run standalone outside the CLI wrapper.
+    ./fix-linux-runtime-env.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src-tauri/src/main.rs \
+      --subst-var-by GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules" \
+      --subst-var-by GST_PLUGIN_SYSTEM_PATH_1_0 "${gstPluginPath}" \
+      --subst-var-by GSETTINGS_SCHEMAS_PATH "${gsettingsSchemasPath}" \
+      --subst-var-by GDK_PIXBUF_MODULE_FILE "${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+  '';
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-qDTVtZ1raQawNDkMgxgRXkUFTSojHfL2tDzJJK9mSw0=";
+  };
+
+  # autoPatchelfHook patches prebuilt native Node addons (@tauri-apps/cli, sharp)
+  # against liblzma.so.5 (xz) and libstdc++.so.6 (stdenv.cc.cc.lib).
+  nativeBuildInputs = [
+    autoPatchelfHook
+    nodejs
+    pnpmConfigHook
+    pnpm
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    xz
+  ];
+
+  autoPatchelfIgnoreMissingDeps =
+    lib.optionals (!stdenv.hostPlatform.isMusl) [ "libc.musl-*.so.*" ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [ "libc.so.6" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run cli:build
+    CI=true pnpm prune --prod
+    find node_modules -xtype l -delete
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pake $out/bin
+    cp -r dist node_modules package.json pnpm-lock.yaml src-tauri $out/lib/pake/
+
+    makeBinaryWrapper ${lib.getExe nodejs} $out/bin/pake \
+      --add-flag "$out/lib/pake/dist/cli.js" \
+      --prefix PATH : "${runtimePath}" \
+      --prefix PKG_CONFIG_PATH : "${lib.makeSearchPathOutput "dev" "lib/pkgconfig" allLibraries}:${
+        lib.makeSearchPathOutput "dev" "share/pkgconfig" allLibraries
+      }" \
+      --suffix RUSTFLAGS " " "-C link-arg=-Wl,-rpath,${runtimeLibraryPath}" \
+      --set-default npm_config_manage_package_manager_versions "false" \
+      --set-default NO_UPDATE_NOTIFIER "1" \
+      --set-default TAURI_LINUX_AYATANA_APPINDICATOR "1" \
+      ${lib.optionalString (
+        defaultTargets != ""
+      ) ''--set-default PAKE_DEFAULT_TARGETS "${defaultTargets}"''}
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  postInstallCheck = ''
+    $out/lib/pake/node_modules/.bin/tauri --version
+    ${lib.getExe nodejs} --input-type=module -e "import { createRequire } from 'node:module'; const sharp = createRequire('$out/lib/pake/package.json')('sharp'); console.log(sharp.versions);"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Turn any webpage into a desktop app with Rust and Tauri";
+    homepage = "https://github.com/tw93/Pake";
+    changelog = "https://github.com/tw93/Pake/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rebizzz ];
+    mainProgram = "pake";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
