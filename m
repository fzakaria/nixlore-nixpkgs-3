From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter-unattended-wayland: init at 1.5.5
Date: Wed, 09 Sep 2026 20:40:56 +0000
Message-ID: <561724.patch.7b7fc67422cb@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724/commits/7b7fc67422cbe602bc3dc1ee811d4c71149a245c
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdrmtap/package.nix         |  81 ++++++++++
 .../README.md                                 |  32 ++++
 .../greeter_test.py                           | 138 ++++++++++++++++++
 .../package.nix                               | 137 +++++++++++++++++
 .../plasmalogin.patch                         |  12 ++
 .../reenter-wrapper.patch                     |  19 +++
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  11 +-
 7 files changed, 429 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libdrmtap/package.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/greeter_test.py
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/plasmalogin.patch
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch

diff --git a/pkgs/by-name/li/libdrmtap/package.nix b/pkgs/by-name/li/libdrmtap/package.nix
new file mode 100644
index 000000000000..fd7f211b9e05
--- /dev/null
+++ b/pkgs/by-name/li/libdrmtap/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libdrm,
+  libglvnd,
+  libva,
+  rustdesk-flutter,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdrmtap";
+  inherit (rustdesk-flutter.libdrmtapSource) version;
+
+  src = fetchFromGitHub {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-source";
+    owner = "rustdesk-org";
+    repo = "libdrmtap";
+    inherit (rustdesk-flutter.libdrmtapSource) rev hash;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "static"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libdrm
+    libglvnd
+    libva
+  ];
+
+  postPatch = ''
+    patchShebangs --build tools/check-abi-symbols.sh
+
+    # Keep GPU libraries loaded lazily, with paths that work on NixOS.
+    substituteInPlace src/gpu_egl.c \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libglvnd}/lib/libEGL.so.1"' \
+      --replace-fail '"libEGL.so"' '"${lib.getLib libglvnd}/lib/libEGL.so"' \
+      --replace-fail '"libGLESv2.so.2"' '"${lib.getLib libglvnd}/lib/libGLESv2.so.2"' \
+      --replace-fail '"libGLESv2.so"' '"${lib.getLib libglvnd}/lib/libGLESv2.so"'
+  '';
+
+  mesonFlags = [
+    # RustDesk loads the library in its own service and does not use the helper.
+    (lib.mesonEnable "helper" false)
+    (lib.mesonEnable "egl" true)
+  ];
+
+  doCheck = true;
+  # Integration tests require a DRM device.
+  mesonCheckFlags = [
+    "--suite"
+    "unit"
+  ];
+
+  postInstall = ''
+    moveToOutput lib/libdrmtap.a "$static"
+  '';
+
+  meta = {
+    description = "DRM/KMS screen capture library for Linux";
+    homepage = "https://github.com/rustdesk-org/libdrmtap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ telometto ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
new file mode 100644
index 000000000000..f3311c170e7f
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
@@ -0,0 +1,32 @@
+# RustDesk unattended Wayland builds
+
+`rustdesk-flutter-unattended-wayland` enables upstream's `drm` and `drm-wake` features for unattended Wayland access using the same stable release as `rustdesk-flutter`.
+It inherits the source, Cargo dependencies, Flutter SDK, and Dart lockfiles from that package.
+Both variants install the `rustdesk` executable and the same desktop entries, so only one of them should be enabled on a system or user profile.
+
+DRM capture needs a root service running `rustdesk --service`, access to the host's DRM devices, and the `uinput` kernel module for remote input (installing the package does not configure the service nor authentication).
+The ID/relay backend is provided by the separate `services.rustdesk-server` module, not the desktop capture service.
+
+The library is loaded from an absolute Nix store path. After `sudo` strips library paths, session subprocesses re-enter the package wrapper so they run the same ELF as the service (required by upstream's IPC peer checks).
+The host system has to provide working `sudo`/`su` because binaries copied into the Nix store will not work for this.
+
+`plasmalogin.patch` makes the service and login-screen checks recognize Plasma Login's Wayland greeter alongside GDM and SDDM.
+When the service has `allow-drm-capture` enabled, it forwards that setting to a fresh greeter server before the account's settings have synced.
+
+## Updating
+
+1. Update `rustdesk-flutter` to the desired stable release, including its source, Cargo dependencies, and Dart lockfiles
+2. Check the `LIBDRMTAP_SHA_PINNED` produced by the `build.py` script and update `libdrmtap` to that revision
+3. Check the `reenter-wrapper.patch`, the DRM loader path, and the `extended_text` substitution against the new source and inherited lockfile
+4. Check whether upstream recognizes `plasmalogin` and remove `plasmalogin.patch` once the greeter test passes without it
+5. Verify the libdrmtap ABI and the `drm` / `drm-wake` features, then build both variants and run the package tests:
+
+```sh
+nix-build -A libdrmtap --no-out-link
+nix-build -A rustdesk-flutter --no-out-link
+nix-build -A rustdesk-flutter-unattended-wayland --no-out-link
+nix-build -A rustdesk-flutter-unattended-wayland.tests.version --no-out-link
+nix-build -A rustdesk-flutter-unattended-wayland.tests.greeter --no-out-link
+```
+
+Manually verify that unattended access actually works before relying on it (both greeter and lock-screen).
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/greeter_test.py b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/greeter_test.py
new file mode 100644
index 000000000000..5a9de5e939a9
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/greeter_test.py
@@ -0,0 +1,138 @@
+"""Run the pinned Linux server launch and login checks with a synthetic seat0."""
+
+import subprocess
+import sys
+import tempfile
+from pathlib import Path
+
+
+def item(source, signature):
+    """Extract a Rust item through its closing brace at the same indentation."""
+    start = source.index(signature)
+    indent = signature[: len(signature) - len(signature.lstrip())]
+    end = source.index("\n" + indent + "}", start)
+    return source[start : end + len(indent) + 2]
+
+
+source = Path(sys.argv[1])
+base = (source / "libs/base/src/platform/linux.rs").read_text()
+linux = (source / "src/platform/linux.rs").read_text()
+harness = r"""
+use std::env;
+use desktop::Desktop;
+const DISPLAY_SERVER_WAYLAND: &str = "wayland";
+const LOGIND_SESSION_ARG: &str = "--logind-session=";
+mod desktop {
+    use super::DISPLAY_SERVER_WAYLAND;
+    #[derive(Default)]
+    DESKTOP
+    impl Desktop {
+        METHODS
+    }
+}
+FUNCTIONS
+
+// Synthetic logind session, with no TTY or compositor probing.
+fn get_values_of_seat0_with_gdm_wayland(indices: &[usize]) -> Vec<String> {
+    line_values(indices, &format!("c1 900 {} seat0", env::args().nth(1).unwrap()))
+}
+fn get_display_server_of_session(_: &str) -> String { env::args().nth(2).unwrap() }
+fn is_wayland_tty_greeter(_: &str, _: &str) -> bool { false }
+
+mod base { pub mod config { pub mod keys {
+    pub const OPTION_ALLOW_DRM_CAPTURE: &str = "allow-drm-capture";
+}}}
+struct Config;
+impl Config {
+    fn get_bool_option(key: &str) -> bool {
+        assert_eq!(key, "allow-drm-capture");
+        env::var_os("SERVICE_DRM").is_some()
+    }
+}
+
+// Capture the actual --server environment instead of spawning a child.
+type Child = Vec<(&'static str, String)>;
+type ResultType<T> = Result<T, ()>;
+fn get_cur_term(_: &str) -> Option<String> { None }
+fn suggest_best_term() -> String { "xterm".into() }
+fn run_me(_: Vec<&str>) -> ResultType<Child> { panic!("unexpected root launch") }
+fn run_as_user(args: Vec<&str>, user: Option<(String, String)>, envs: Child)
+    -> ResultType<Option<Child>>
+{
+    assert_eq!(args, ["--server"]);
+    assert_eq!(user.unwrap(), ("900".into(), env::args().nth(1).unwrap()));
+    Ok(Some(envs))
+}
+
+fn main() {
+    let args: Vec<_> = env::args().collect();
+    let mut desktop = Desktop::default();
+    desktop.username = args[1].clone();
+    desktop.protocol = args[2].clone();
+    desktop.uid = "900".into();
+    let login: bool = args[3].parse().unwrap();
+    let capture: bool = args[4].parse().unwrap();
+    let child = try_start_server_(Some(&desktop)).unwrap().unwrap();
+    assert_eq!(desktop.is_login_wayland(), login, "service classification: {args:?}");
+    // A fresh account has no synced option. Only the forwarded setting can enable DRM.
+    env::remove_var("SERVICE_DRM");
+    for (key, value) in child { env::set_var(key, value); }
+    assert_eq!(drm_capture_enabled(), capture, "fresh server: {args:?}");
+    assert_eq!(is_login_screen_wayland(), login, "login screen: {args:?}");
+}
+"""
+methods = "\n".join(
+    item(linux, "        " + signature)
+    for signature in (
+        "pub fn is_wayland(",
+        "pub fn is_login_wayland(",
+        "pub(super) fn root_server_session(",
+        "pub(super) fn uses_service_environment(",
+    )
+)
+functions = [
+    item(base, "pub fn is_gdm_user("),
+    item(base, "fn line_values("),
+    next(
+        line
+        for line in linux.splitlines()
+        if line.startswith("pub(crate) const ENV_DRM_CAPTURE:")
+    ),
+    item(linux, "pub fn drm_capture_enabled("),
+    item(linux, "pub fn is_login_screen_wayland("),
+    item(linux, "fn append_audio_latency_envs("),
+    item(linux, "fn try_start_server_("),
+]
+with tempfile.TemporaryDirectory() as scratch:
+    program = Path(scratch) / "greeter.rs"
+    program.write_text(
+        harness.replace("DESKTOP", item(linux, "    pub struct Desktop {"))
+        .replace("METHODS", methods)
+        .replace("FUNCTIONS", "\n".join(functions))
+    )
+    executable = program.with_suffix("")
+    subprocess.run(
+        [
+            "rustc",
+            "--edition=2021",
+            "--cfg",
+            'feature="drm"',
+            program,
+            "-o",
+            executable,
+        ],
+        check=True,
+    )
+    # account, session type, service DRM opt-in, login screen, fresh child DRM
+    for account, protocol, enabled, login, capture in [
+        ("plasmalogin", "wayland", True, "true", "true"),
+        ("sddm", "wayland", True, "true", "true"),
+        ("desktop", "wayland", True, "false", "false"),
+        ("plasmalogin", "wayland", False, "true", "false"),
+        ("plasmalogin", "x11", True, "false", "false"),
+    ]:
+        subprocess.run(
+            [executable, account, protocol, login, capture],
+            env={"SERVICE_DRM": "Y"} if enabled else {},
+            check=True,
+        )
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
new file mode 100644
index 000000000000..19fb25bf704b
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  rustdesk-flutter,
+  libdrmtap,
+  libglvnd,
+  systemd,
+  procps,
+  coreutils,
+  findutils,
+  util-linux,
+  getent,
+  gawk,
+  gnugrep,
+  gnused,
+  which,
+  xdg-utils,
+  testers,
+  applyPatches,
+  runCommand,
+  python3,
+  rustc,
+  stdenv,
+}:
+
+rustdesk-flutter.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    cargoBuildFeatures = previousAttrs.cargoBuildFeatures ++ [
+      "drm"
+      "drm-wake"
+    ];
+
+    __structuredAttrs = true;
+
+    # passAsFile is ignored with structured attributes.
+    pubspecLockFilePath = builtins.toFile "rustdesk-pubspec.lock" previousAttrs.pubspecLockFile;
+
+    patches = previousAttrs.patches ++ [
+      ./reenter-wrapper.patch
+      ./plasmalogin.patch
+    ];
+
+    postPatch = ''
+      # Root must load the capture library from a trusted absolute path.
+      substituteInPlace libs/scrap/src/common/drmtap_dl.rs \
+        --replace-fail '/usr/lib/rustdesk/libdrmtap.so.0' '${lib.getLib libdrmtap}/lib/libdrmtap.so.0'
+      substituteInPlace src/platform/linux.rs \
+        --replace-fail '@rustdesk-wrapper@' '${placeholder "out"}/bin/rustdesk'
+      # Match the extended_text version in the inherited lockfile.
+      substituteInPlace flutter/pubspec.yaml \
+        --replace-fail 'extended_text: 14.0.0' 'extended_text: 15.0.2'
+    ''
+    + previousAttrs.postPatch;
+
+    # Prefer the host's setuid wrappers on NixOS; elsewhere sudo/su are found
+    # through the inherited PATH. Store sudo/su binaries are not setuid.
+    extraWrapProgramArgs =
+      let
+        extraArgs = [
+          "--prefix"
+          "LD_LIBRARY_PATH"
+          ":"
+          (lib.makeLibraryPath [ libglvnd ])
+          "--prefix"
+          "PATH"
+          ":"
+          "/run/wrappers/bin:${
+            lib.makeBinPath [
+              systemd
+              procps
+              coreutils
+              findutils
+              util-linux
+              getent
+              gawk
+              gnugrep
+              gnused
+              which
+              xdg-utils
+            ]
+          }"
+        ];
+      in
+      # Older Flutter builders still use a string for wrapper arguments.
+      if builtins.isList previousAttrs.extraWrapProgramArgs then
+        previousAttrs.extraWrapProgramArgs ++ extraArgs
+      else
+        "${lib.trim previousAttrs.extraWrapProgramArgs} ${lib.escapeShellArgs extraArgs}";
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      rustLibrary="$out/app/$pname/lib/librustdesk.so"
+      test -x "$out/bin/rustdesk"
+      grep -aFq '${lib.getLib libdrmtap}/lib/libdrmtap.so.0' "$rustLibrary"
+      grep -aFq 'enable-drm-display-wake' "$rustLibrary"
+      grep -aFq "$out/bin/rustdesk" "$rustLibrary"
+      if grep -aFq '/usr/lib/rustdesk/libdrmtap.so.0' "$rustLibrary"; then
+        echo 'Unpatched DRM loader path in RustDesk' >&2
+        exit 1
+      fi
+
+      runHook postInstallCheck
+    '';
+
+    passthru = (previousAttrs.passthru or { }) // {
+      tests = (previousAttrs.passthru.tests or { }) // {
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+        };
+        greeter =
+          let
+            source = applyPatches {
+              inherit (finalAttrs) src patches;
+            };
+          in
+          runCommand "rustdesk-wayland-greeter-test"
+            {
+              nativeBuildInputs = [
+                python3
+                rustc
+                stdenv.cc
+              ];
+            }
+            ''
+              python3 ${./greeter_test.py} ${source}
+              touch "$out"
+            '';
+      };
+    };
+
+    meta = previousAttrs.meta // {
+      description = "Remote desktop client with unattended Wayland support";
+      maintainers = with lib.maintainers; [ telometto ];
+    };
+  }
+)
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/plasmalogin.patch b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/plasmalogin.patch
new file mode 100644
index 000000000000..7187d6f78b62
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/plasmalogin.patch
@@ -0,0 +1,12 @@
+Plasma Login runs its Wayland greeter as plasmalogin. Use the same
+classification as SDDM in both the service and the login-screen check.
+
+--- a/libs/base/src/platform/linux.rs
++++ b/libs/base/src/platform/linux.rs
+@@ -75,5 +75,5 @@
+ #[inline]
+ pub fn is_gdm_user(username: &str) -> bool {
+-    username == "gdm" || username == "sddm"
++    username == "gdm" || username == "sddm" || username == "plasmalogin"
+     // || username == "lightgdm"
+ }
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch
new file mode 100644
index 000000000000..156d7a090122
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch
@@ -0,0 +1,19 @@
+sudo removes loader env vars when starting a desktop session process.
+Re-enter the Nix wrapper to restore library and executable paths.
+The wrapper execs the same ELF and preserves the DRM IPC peer
+exec check.
+
+diff --git a/src/platform/linux.rs b/src/platform/linux.rs
+--- a/src/platform/linux.rs
++++ b/src/platform/linux.rs
+@@ -1415,7 +1415,9 @@ where
+         Some(id_name) => id_name,
+         None => get_active_user_id_name(),
+     };
+-    let cmd = std::env::current_exe()?;
++    // sudo clears loader vars: re-enter the Nix wrapper for the session.
++    // The wrapper execs the same ELF and preserves the DRM IPC executable check.
++    let cmd = PathBuf::from("@rustdesk-wrapper@");
+     if uid.is_empty() {
+         bail!("No valid uid");
+     }
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index f9e756543cbc..e706f55a62a7 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -267,7 +267,16 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+
+    libdrmtapSource = {
+      # Pinned by LIBDRMTAP_SHA_PINNED in build.py; update with RustDesk.
+      version = "0.6.1";
+      rev = "12600215d37ae66417a8dcef1e56c01ccf2933ac";
+      hash = "sha256-GIUlV15ihiZ1sler4YZCCWpWRixRPVyPzCYBFILVX5o=";
+    };
+  };
 
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
