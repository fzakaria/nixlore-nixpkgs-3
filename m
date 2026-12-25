From: "yeetologist" <71173561+yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] misterdownloadmanager: init at 0.6.1
Date: Fri, 25 Dec 2026 15:06:26 +0000
Message-ID: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
In-Reply-To: <607250@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250/commits/826f2743fb6368b42aa64fe4b206898731d8c4af
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Gemini 4 Neon)
---
 .../chromium-native-messaging-host.json       |  11 +
 .../disable-auto-browser-registration.patch   |  28 +++
 .../disable-self-update.patch                 |  22 ++
 .../firefox-native-messaging-host.json        |   9 +
 .../fix-autostart-path.patch                  | 131 ++++++++++
 .../mi/misterdownloadmanager/package.nix      | 230 ++++++++++++++++++
 .../use-system-helpers.patch                  | 199 +++++++++++++++
 7 files changed, 630 insertions(+)
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/chromium-native-messaging-host.json
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/disable-auto-browser-registration.patch
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/disable-self-update.patch
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/firefox-native-messaging-host.json
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/fix-autostart-path.patch
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/package.nix
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/use-system-helpers.patch

diff --git a/pkgs/by-name/mi/misterdownloadmanager/chromium-native-messaging-host.json b/pkgs/by-name/mi/misterdownloadmanager/chromium-native-messaging-host.json
new file mode 100644
index 000000000000..d21cdb147745
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/chromium-native-messaging-host.json
@@ -0,0 +1,11 @@
+{
+  "name": "com.misterdownloadmanager.host",
+  "description": "Mister Download Manager",
+  "path": "@out@/bin/misterdownloadmanager-nmhost",
+  "type": "stdio",
+  "allowed_origins": [
+    "chrome-extension://oogbclbbninliongijffeeggalppliok/",
+    "chrome-extension://ejoleppdfgjdndddcjoehopknmlglojp/",
+    "chrome-extension://hboeebimpjfagammfmiepdadlgmoddag/"
+  ]
+}
diff --git a/pkgs/by-name/mi/misterdownloadmanager/disable-auto-browser-registration.patch b/pkgs/by-name/mi/misterdownloadmanager/disable-auto-browser-registration.patch
new file mode 100644
index 000000000000..c6a957c69cde
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/disable-auto-browser-registration.patch
@@ -0,0 +1,28 @@
+--- a/crates/app/src/unix.rs
++++ b/crates/app/src/unix.rs
+@@ -879,6 +879,12 @@
+     if cfg!(target_os = "android") {
+         return;
+     }
++    // Nix installations ship declarative native messaging manifests; do not write
++    // per-user manifests pointing into immutable Nix store paths at startup.
++    let store = option_env!("NIX_STORE").unwrap_or("/nix/store");
++    if std::env::current_exe().is_ok_and(|p| p.starts_with(store)) {
++        return;
++    }
+     let started = std::thread::Builder::new()
+         .name("register-browsers".into())
+         .spawn(|| register_browsers_now(REGISTER_LIMIT, "--repair"));
+--- a/crates/nmhost/src/main.rs
++++ b/crates/nmhost/src/main.rs
+@@ -1941,7 +1941,9 @@
+     // Linux, the .deb's or .rpm's helper for one user: no offer in the home folder, which the
+     // package manager couldn't take away with the package (#266); the app's window offers it.
+     #[cfg(target_os = "linux")]
+-    let offer = all_users || program != std::path::Path::new(PACKAGED_HOST);
++    let offer = all_users
++        || (program != std::path::Path::new(PACKAGED_HOST)
++            && !program.starts_with(option_env!("NIX_STORE").unwrap_or("/nix/store")));
+     #[cfg(not(target_os = "linux"))]
+     let offer = true;
+     if let Some(id) = store_id().filter(|_| offer) {
diff --git a/pkgs/by-name/mi/misterdownloadmanager/disable-self-update.patch b/pkgs/by-name/mi/misterdownloadmanager/disable-self-update.patch
new file mode 100644
index 000000000000..35b32bdaf38f
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/disable-self-update.patch
@@ -0,0 +1,22 @@
+--- a/crates/tools/src/update.rs
++++ b/crates/tools/src/update.rs
+@@ -65,6 +65,9 @@
+                 Install::Source
+             };
+         }
++        if exe.starts_with(option_env!("NIX_STORE").unwrap_or("/nix/store")) {
++            return Install::System;
++        }
+         if std::env::var_os("APPIMAGE").is_some() {
+             return Install::AppImage;
+         }
+@@ -245,6 +248,9 @@
+ /// updates. Else the plain programs (.tar.gz), which MDM replaces itself. A path that isn't
+ /// UTF-8 is never one of the packages'.
+ fn linux_package(exe: &Path, owns: &dyn Fn(&str, &[&str]) -> bool) -> Install {
++    if exe.starts_with(option_env!("NIX_STORE").unwrap_or("/nix/store")) {
++        return Install::System;
++    }
+     let Some(path) = exe.to_str() else {
+         return Install::TarGz;
+     };
diff --git a/pkgs/by-name/mi/misterdownloadmanager/firefox-native-messaging-host.json b/pkgs/by-name/mi/misterdownloadmanager/firefox-native-messaging-host.json
new file mode 100644
index 000000000000..018477905a9a
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/firefox-native-messaging-host.json
@@ -0,0 +1,9 @@
+{
+  "name": "com.misterdownloadmanager.host",
+  "description": "Mister Download Manager",
+  "path": "@out@/bin/misterdownloadmanager-nmhost",
+  "type": "stdio",
+  "allowed_extensions": [
+    "integration@misterdownloadmanager.com"
+  ]
+}
diff --git a/pkgs/by-name/mi/misterdownloadmanager/fix-autostart-path.patch b/pkgs/by-name/mi/misterdownloadmanager/fix-autostart-path.patch
new file mode 100644
index 000000000000..41ecf4dec337
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/fix-autostart-path.patch
@@ -0,0 +1,131 @@
+--- a/crates/app/src/unix.rs
++++ b/crates/app/src/unix.rs
+@@ -237,7 +237,40 @@
+ pub fn program() -> Option<PathBuf> {
+     std::env::var_os("APPIMAGE")
+         .map(PathBuf::from)
+-        .or_else(|| std::env::current_exe().ok().map(present))
++        .or_else(|| std::env::current_exe().ok().map(present).map(nix_wrapper))
++}
++
++/// For a Nix `wrapProgram` target (`.<name>-wrapped`), resolve back to its sibling wrapper
++/// (`<name>`) so immediate restarts inherit the wrapped environment.
++fn nix_wrapper(exe: PathBuf) -> PathBuf {
++    let store = option_env!("NIX_STORE").unwrap_or("/nix/store");
++    if exe.starts_with(store)
++        && let Some(name) = exe
++            .file_name()
++            .and_then(|n| n.to_str())
++            .and_then(|n| n.strip_prefix('.'))
++            .and_then(|n| n.strip_suffix("-wrapped"))
++    {
++        let wrapper = exe.with_file_name(name);
++        if wrapper.is_file() {
++            return wrapper;
++        }
++    }
++    exe
++}
++
++/// The program to persist in an XDG autostart entry: for a Nix store binary, always use
++/// its bare executable name (`misterdownloadmanager`) rather than an immutable store path
++/// that becomes outdated on upgrades or breaks after garbage collection.
++fn startup_program() -> Option<PathBuf> {
++    let exe = program()?;
++    let store = option_env!("NIX_STORE").unwrap_or("/nix/store");
++    if exe.starts_with(store)
++        && let Some(name) = exe.file_name().and_then(|n| n.to_str())
++    {
++        return Some(PathBuf::from(name));
++    }
++    Some(exe)
+ }
+ 
+ /// A running program's path as it is on disk now: Linux says `<path> (deleted)` once an upgrade
+@@ -636,7 +669,7 @@
+ /// ran, an AppImage moved) or another copy of MDM's isn't this one starting: Options says off,
+ /// and ticking it writes the entry for this program.
+ pub fn run_at_startup() -> bool {
+-    let (Some(file), Some(exe)) = (startup_file(), program()) else {
++    let (Some(file), Some(exe)) = (startup_file(), startup_program()) else {
+         return false;
+     };
+     let Ok(text) = std::fs::read_to_string(&file) else {
+@@ -683,6 +716,23 @@
+     if program.ends_with(DELETED) {
+         return StartupState::Stale;
+     }
++    let store = option_env!("NIX_STORE").unwrap_or("/nix/store");
++    if !macos
++        && !exe.is_absolute()
++        && Path::new(&program).starts_with(store)
++        && let Some(target_name) = exe.file_name().and_then(|n| n.to_str())
++        && Path::new(&program)
++            .file_name()
++            .and_then(|n| n.to_str())
++            .is_some_and(|n| {
++                n == target_name
++                    || n.strip_prefix('.')
++                        .and_then(|s| s.strip_suffix("-wrapped"))
++                        == Some(target_name)
++            })
++    {
++        return StartupState::Stale;
++    }
+     let Some(found) = resolve(&program) else {
+         return StartupState::Stale;
+     };
+@@ -765,17 +815,26 @@
+              </dict>\n</plist>\n"
+         )
+     } else {
+-        // Desktop Entry quoting: the path in double quotes, with \ " ` $ escaped.
+-        let quoted: String = exe
+-            .chars()
+-            .flat_map(|c| match c {
+-                '\\' | '"' | '`' | '$' => vec!['\\', c],
+-                c => vec![c],
+-            })
+-            .collect();
++        // Leave bare command names unquoted; quote paths per Desktop Entry spec.
++        let exec = if !exe.contains('/')
++            && !exe
++                .chars()
++                .any(|c| c.is_whitespace() || matches!(c, '\\' | '"' | '`' | '$'))
++        {
++            exe
++        } else {
++            let quoted: String = exe
++                .chars()
++                .flat_map(|c| match c {
++                    '\\' | '"' | '`' | '$' => vec!['\\', c],
++                    c => vec![c],
++                })
++                .collect();
++            format!("\"{quoted}\"")
++        };
+         format!(
+             "[Desktop Entry]\nType=Application\nName=Mister Download Manager\n\
+-             Exec=\"{quoted}\" {arg}\nIcon=misterdownloadmanager\nTerminal=false\n\
++             Exec={exec} {arg}\nIcon=misterdownloadmanager\nTerminal=false\n\
+              X-GNOME-Autostart-enabled=true\n"
+         )
+     }
+@@ -811,7 +870,7 @@
+ }
+ 
+ pub fn set_run_at_startup(on: bool) {
+-    let (Some(file), Some(exe)) = (startup_file(), program()) else {
++    let (Some(file), Some(exe)) = (startup_file(), startup_program()) else {
+         return;
+     };
+     write_startup_entry(&file, &exe, on);
+@@ -835,7 +894,7 @@
+ /// upgrade replaced it while it ran, an AppImage moved since. One turned off in the desktop's
+ /// startup settings stays off, and another copy's that is still there stays that copy's.
+ pub fn update_run_at_startup() {
+-    let (Some(file), Some(exe)) = (startup_file(), program()) else {
++    let (Some(file), Some(exe)) = (startup_file(), startup_program()) else {
+         return;
+     };
+     let Ok(text) = std::fs::read_to_string(&file) else {
diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
new file mode 100644
index 000000000000..d9bc8a6f7605
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/package.nix
@@ -0,0 +1,230 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  cmake,
+  copyDesktopItems,
+  gitMinimal,
+  imagemagick,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  perl,
+  pkg-config,
+  aws-lc,
+  alsa-utils,
+  deno,
+  ffmpeg,
+  fontconfig,
+  gallery-dl,
+  glib,
+  gsettings-desktop-schemas,
+  libglvnd,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxxf86vm,
+  pulseaudio,
+  systemd,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
+  yt-dlp,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  dlopenLibs = [
+    libglvnd
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxxf86vm
+    wayland
+    vulkan-loader
+  ];
+
+  helperTools = [
+    deno
+    ffmpeg
+    gallery-dl
+    yt-dlp
+  ];
+
+  desktopTools = [
+    alsa-utils
+    fontconfig
+    glib
+    pulseaudio
+    systemd
+    xdg-utils
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "misterdownloadmanager";
+  version = "0.6.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "anefzaoui";
+    repo = "misterdownloadmanager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gkg4uNnQ7q0V7jtV/kG6fTowvBcS9koZmLYXpM/1bWM=";
+  };
+
+  cargoHash = "sha256-uCIObl5ltonpX69V8GBNVTvsjrUmgE9zC60ThvEz3gw=";
+
+  patches = [
+    # Nix-specific: treat binaries under /nix/store as system-managed so MDM disables self-updates.
+    ./disable-self-update.patch
+    # Nix-specific: use Nix-provided helper binaries exclusively and disable MDM's helper downloader/auto-updater.
+    ./use-system-helpers.patch
+    # Nix-specific: write stable `misterdownloadmanager` in XDG autostart entries instead of immutable store paths,
+    # and resolve `.misterdownloadmanager-wrapped` back to its wrapper for in-place restarts.
+    ./fix-autostart-path.patch
+    # Nix-specific: suppress automatic startup `nmhost --repair` and Chromium extension offers so declarative
+    # native messaging manifests are not shadowed by per-user manifests pointing into the Nix store.
+    ./disable-auto-browser-registration.patch
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "mdm-app"
+    "-p"
+    "mdm-nmhost"
+    "-p"
+    "mdm-cli"
+    "-p"
+    "mdm-mcp"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    gitMinimal
+    imagemagick
+    makeBinaryWrapper
+    perl
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "misterdownloadmanager";
+      desktopName = "Mister Download Manager";
+      comment = "Download manager";
+      exec = "misterdownloadmanager %U";
+      icon = "misterdownloadmanager";
+      startupWMClass = "misterdownloadmanager";
+      categories = [
+        "Network"
+        "FileTransfer"
+      ];
+      mimeTypes = [
+        "x-scheme-handler/magnet"
+        "application/x-bittorrent"
+      ];
+      keywords = [
+        "mdm"
+        "idm"
+        "download manager"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 "art/Mister Download Manager.png" "$TMPDIR/mdm-icon.png"
+    install -d $out/share/icons/hicolor/256x256/apps
+    magick "$TMPDIR/mdm-icon.png" -resize 256x256 \
+      $out/share/icons/hicolor/256x256/apps/misterdownloadmanager.png
+
+    install -Dm644 crates/app/assets/icons/app/mdm-symbolic.svg \
+      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg
+
+    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+    substitute "${./firefox-native-messaging-host.json}" \
+      "$out/lib/mozilla/native-messaging-hosts/com.misterdownloadmanager.host.json" \
+      --replace-fail '@out@' "$out"
+
+    mkdir -p "$out/etc/chromium/native-messaging-hosts" "$out/etc/opt/chrome/native-messaging-hosts"
+    substitute "${./chromium-native-messaging-host.json}" \
+      "$out/etc/chromium/native-messaging-hosts/com.misterdownloadmanager.host.json" \
+      --replace-fail '@out@' "$out"
+    install -Dm644 \
+      "$out/etc/chromium/native-messaging-hosts/com.misterdownloadmanager.host.json" \
+      "$out/etc/opt/chrome/native-messaging-hosts/com.misterdownloadmanager.host.json"
+
+    wrapProgram $out/bin/misterdownloadmanager \
+      --unset APPIMAGE \
+      --prefix PATH : ${lib.makeBinPath helperTools} \
+      --suffix PATH : ${lib.makeBinPath desktopTools} \
+      --suffix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
+
+    wrapProgram $out/bin/misterdownloadmanager-cli \
+      --unset APPIMAGE \
+      --prefix PATH : ${lib.makeBinPath helperTools}
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath dlopenLibs} $out/bin/.misterdownloadmanager-wrapped
+  '';
+
+  # Upstream enables fat LTO + codegen-units=1 in [profile.release] and tunes [profile.dev] for tests.
+  checkType = "debug";
+
+  nativeCheckInputs = [ cacert ];
+
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    # Keep TMP/TEMP/TMPDIR separate from $NIX_BUILD_TOP so mdm-nmhost tests do not treat target/ as a temp dir.
+    mkdir -p "$NIX_BUILD_TOP/check-tmp"
+    export TMPDIR="$NIX_BUILD_TOP/check-tmp"
+    export TMP="$TMPDIR"
+    export TEMP="$TMPDIR"
+  '';
+
+  checkFlags = [
+    # Assumes /usr/bin exists on the host filesystem.
+    "--skip=proc::tests::a_helper_gets_the_package_folders_after_its_path"
+    # Requires system fonts installed in the sandbox.
+    "--skip=theme::glyph_tests::every_language_draws_its_marks"
+    # Copies /bin/sh to misterdownloadmanager-nmhost, which fails under the sandbox's multicall busybox /bin/sh.
+    "--skip=unix::host_copy_tests::the_helper_is_replaced_while_a_browser_runs_it"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/misterdownloadmanager-cli";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Download manager with torrents, video downloads, and browser integration";
+    homepage = "https://misterdownloadmanager.com";
+    changelog = "https://github.com/anefzaoui/misterdownloadmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      yeetologist
+      kaayzouee
+    ];
+    mainProgram = "misterdownloadmanager";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/mi/misterdownloadmanager/use-system-helpers.patch b/pkgs/by-name/mi/misterdownloadmanager/use-system-helpers.patch
new file mode 100644
index 000000000000..d92894e75212
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/use-system-helpers.patch
@@ -0,0 +1,199 @@
+--- a/crates/tools/src/lib.rs
++++ b/crates/tools/src/lib.rs
+@@ -135,9 +135,26 @@
+     FROZEN.store(true, std::sync::atomic::Ordering::SeqCst);
+ }
+ 
++/// Whether MDM is running from a Nix store path, where helpers are provided by Nix
++/// and MDM must not download or auto-update its own copies.
++pub(crate) fn in_nix_store() -> bool {
++    #[cfg(target_os = "linux")]
++    {
++        static IN: std::sync::OnceLock<bool> = std::sync::OnceLock::new();
++        *IN.get_or_init(|| {
++            let store = option_env!("NIX_STORE").unwrap_or("/nix/store");
++            std::env::current_exe().is_ok_and(|p| p.starts_with(store))
++        })
++    }
++    #[cfg(not(target_os = "linux"))]
++    {
++        false
++    }
++}
++
+ /// Whether [`freeze_helpers`] was called.
+ pub fn helpers_frozen() -> bool {
+-    FROZEN.load(std::sync::atomic::Ordering::SeqCst)
++    FROZEN.load(std::sync::atomic::Ordering::SeqCst) || in_nix_store()
+ }
+ 
+ impl Error {
+@@ -227,6 +244,9 @@
+ /// maintainer's Windows 7 builds, which MDM's signed list names: `win7`); None where there is
+ /// none (the system's yt-dlp, or one chosen in Helpers, works there).
+ pub fn ytdlp_asset() -> Option<&'static str> {
++    if in_nix_store() {
++        return None;
++    }
+     ytdlp_asset_for(OS, std::env::consts::ARCH)
+ }
+ 
+@@ -449,6 +469,9 @@
+ }
+ 
+ fn own_ytdlp(dir: &Path) -> Option<Installed> {
++    if in_nix_store() {
++        return None;
++    }
+     let text = std::fs::read(dir.join("yt-dlp").join("current.json")).ok()?;
+     let i: Installed = serde_json::from_slice(&text).ok()?;
+     // macOS: the one-file build earlier versions installed can't run from a downloaded app
+--- a/crates/tools/src/ffmpeg.rs
++++ b/crates/tools/src/ffmpeg.rs
+@@ -82,7 +82,7 @@
+ /// ffmpeg comes with its runtime. Where it doesn't, the person's own (chosen in Helpers) or the
+ /// system's is used.
+ pub fn available() -> bool {
+-    build().is_some() && !in_flatpak()
++    build().is_some() && !in_flatpak() && !crate::in_nix_store()
+ }
+ 
+ /// Whether MDM runs in a Flatpak (its `/.flatpak-info`). Looked at once per run: [`available`] is
+@@ -420,6 +420,9 @@
+ 
+ /// MDM's own install in `dir`.
+ fn own(dir: &Path) -> Option<Installed> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     std::fs::read(dir.join("ffmpeg").join("current.json"))
+         .ok()
+         .and_then(|text| serde_json::from_slice::<Installed>(&text).ok())
+@@ -450,6 +453,9 @@
+     progress: Option<&crate::update::Progress>,
+     floor: Option<&str>,
+ ) -> Result<Got, Error> {
++    if crate::helpers_frozen() {
++        return Err(Error::Frozen);
++    }
+     // No copy of MDM's own yet: the one that came with MDM, when it brings one (#2350), without
+     // a download. The automatic check replaces it when the signed list names a newer one.
+     if own(dir).is_none()
+--- a/crates/tools/src/gallery.rs
++++ b/crates/tools/src/gallery.rs
+@@ -45,6 +45,9 @@
+ 
+ /// gallery-dl's program for this system and processor in its releases: see [`asset_for`].
+ pub fn asset() -> Option<&'static str> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     asset_for(crate::OS, std::env::consts::ARCH)
+ }
+ 
+@@ -150,6 +153,9 @@
+ }
+ 
+ fn own(dir: &Path) -> Option<Installed> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     let text = std::fs::read(dir.join("gallery-dl").join("current.json")).ok()?;
+     let i: Installed = serde_json::from_slice(&text).ok()?;
+     i.exe.is_file().then_some(i)
+--- a/crates/tools/src/node.rs
++++ b/crates/tools/src/node.rs
+@@ -84,7 +84,7 @@
+ 
+ /// Whether MDM downloads a Node.js of its own on this system ([`build`]).
+ pub fn available() -> bool {
+-    build().is_some()
++    build().is_some() && !crate::in_nix_store()
+ }
+ 
+ /// [`build`] for a system and a processor, as Rust names them (`std::env::consts`).
+@@ -183,6 +183,9 @@
+ 
+ /// MDM's own Node.js in the tools folder `dir` (`dir/node/current.json`), if any and still there.
+ pub fn installed(dir: &Path) -> Option<Installed> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     crate::autoupdate::current_in(&dir.join("node")).filter(|i| i.exe.starts_with(dir.join("node")))
+ }
+ 
+@@ -233,6 +236,9 @@
+     source: &Source<'_>,
+ ) -> Result<crate::autoupdate::Got, Error> {
+     use crate::autoupdate::{Got, kept, settle};
++    if crate::helpers_frozen() {
++        return Err(Error::Frozen);
++    }
+     let build = build().ok_or_else(|| Error::Missing("Node.js build for this system".into()))?;
+     let root = dir.join("node");
+     let _installing = crate::autoupdate::installing(&root, "node")?;
+--- a/crates/tools/src/deno.rs
++++ b/crates/tools/src/deno.rs
+@@ -10,6 +10,9 @@
+ 
+ /// MDM's own Deno in the tools folder `dir` (`dir/deno/current.json`), if any and still there.
+ pub fn installed(dir: &Path) -> Option<Installed> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     crate::autoupdate::current_in(&dir.join("deno")).filter(|i| i.exe.starts_with(dir.join("deno")))
+ }
+ 
+--- a/crates/tools/src/jsruntime.rs
++++ b/crates/tools/src/jsruntime.rs
+@@ -353,6 +353,9 @@
+ /// installed; either only in a version yt-dlp can use ([`old_enough`]). In Windows 7's build, the
+ /// QuickJS that came with its yt-dlp ([`crate::win7::quickjs`]).
+ pub fn own(dir: &Path) -> Option<Runtime> {
++    if crate::in_nix_store() {
++        return None;
++    }
+     if crate::update::WINDOWS_7 {
+         return own_quickjs(dir);
+     }
+--- a/crates/tools/src/autoupdate.rs
++++ b/crates/tools/src/autoupdate.rs
+@@ -164,7 +164,7 @@
+ /// MDM's own copy of `tool` in the tools folder `dir`, when it is the one used (not overridden by
+ /// a program the person chose).
+ pub fn own(dir: &Path, tool: Tool) -> Option<Installed> {
+-    if tool.chosen(dir).is_some() {
++    if crate::in_nix_store() || tool.chosen(dir).is_some() {
+         return None;
+     }
+     current_in(&tool.root(dir))
+@@ -449,6 +449,9 @@
+ 
+ /// [`apply_staged`], the older folders removed as `tidy` says.
+ fn switch_staged(root: &Path, tidy: Tidy) -> Option<Installed> {
++    if crate::helpers_frozen() {
++        return None;
++    }
+     let staged = staged_in(root)?;
+     let tool = root.file_name()?.to_string_lossy().into_owned();
+     let _installing = installing(root, &tool).ok()?;
+@@ -897,6 +900,9 @@
+     now: i64,
+     install: Install,
+ ) -> Result<Installed, Error> {
++    if crate::helpers_frozen() {
++        return Err(Error::Frozen);
++    }
+     if let Some(mine) = tool.chosen(dir) {
+         return Ok(mine);
+     }
+@@ -943,6 +949,9 @@
+ /// The automatic checks due at `now`, one tool after the other, and the versions waiting for runs
+ /// that ended elsewhere. Nothing is said: each is logged.
+ pub async fn run_due(dir: &Path, net: &mdm_engine::Options, now: i64) -> Vec<(Tool, Checked)> {
++    if crate::helpers_frozen() {
++        return Vec::new();
++    }
+     apply_all_staged(dir);
+     // A Deno of MDM's own left by a run that used it as its Node.js came (#1570).
+     crate::jsruntime::retire_deno(dir);
