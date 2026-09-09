From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustdesk-flutter: enable DRM capture on Linux
Date: Wed, 09 Sep 2026 20:40:57 +0000
Message-ID: <561724.patch.68385355d55c@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724/commits/68385355d55c07977e81400c9d237bd949313cdf
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/README.md    |  38 +++++
 .../ru/rustdesk-flutter/greeter_test.py       | 138 ++++++++++++++++++
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  97 +++++++++++-
 .../ru/rustdesk-flutter/plasmalogin.patch     |  12 ++
 .../ru/rustdesk-flutter/reenter-wrapper.patch |  19 +++
 5 files changed, 301 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/README.md
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/greeter_test.py
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/plasmalogin.patch
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/reenter-wrapper.patch

diff --git a/pkgs/by-name/ru/rustdesk-flutter/README.md b/pkgs/by-name/ru/rustdesk-flutter/README.md
new file mode 100644
index 000000000000..90f1235e86c3
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/README.md
@@ -0,0 +1,38 @@
+# RustDesk on Wayland
+
+`rustdesk-flutter` builds the Linux client with upstream's `drm` and `drm-wake`
+features. **DRM capture is off by default.** Enable `allow-drm-capture` in
+RustDesk settings or set `RUSTDESK_DRM_CAPTURE=Y` for the service. Display
+wake defaults to on when using DRM capture.
+
+Unattended access requires a configured root service running
+`rustdesk --service`, access to the host's DRM devices, and the `uinput`
+kernel module for remote input. Installing the package alone does not start
+the service or configure authentication.
+
+The service loads libdrmtap by its absolute Nix store path. Session processes
+re-enter the wrapper after `sudo` strips library paths, so the service and
+session use the same executable for RustDesk's IPC peer checks. The host
+must provide working `sudo` or `su`.
+
+## Updating
+
+1. Check the source, Cargo hash and Dart lockfiles for the new RustDesk release.
+2. Match the revision in [libdrmtap](../../li/libdrmtap/package.nix) to
+   `LIBDRMTAP_SHA_PINNED` in RustDesk's `build.py`. Verify the library's ABI
+   against `libs/scrap/src/common/drmtap_dl.rs`.
+3. Check `reenter-wrapper.patch`, the DRM loader path and the `extended_text`
+   substitution against the new source and lockfile.
+4. Check whether upstream recognizes the `plasmalogin` Wayland greeter.
+   Remove `plasmalogin.patch` once the greeter test passes without it.
+5. Build the packages and run their checks from the repository root.
+
+```sh
+nix-build --no-out-link -A libdrmtap -A rustdesk-flutter \
+  -A rustdesk-flutter.tests.version -A rustdesk-flutter.tests.greeter
+```
+
+The greeter test uses synthetic sessions to check login-screen detection and
+DRM forwarding to a fresh greeter. With independent SSH or console access,
+verify video, keyboard and pointer after logout, after a service restart at
+the greeter, after login and at the lock screen.
diff --git a/pkgs/by-name/ru/rustdesk-flutter/greeter_test.py b/pkgs/by-name/ru/rustdesk-flutter/greeter_test.py
new file mode 100644
index 000000000000..5a9de5e939a9
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/greeter_test.py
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
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index f9e756543cbc..4054fa8714f0 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -1,13 +1,22 @@
 {
   lib,
+  applyPatches,
   clangStdenv,
   cargo,
   copyDesktopItems,
+  coreutils,
   fetchFromGitHub,
+  findutils,
   flutter329,
   ffmpeg_7,
+  gawk,
+  getent,
+  gnugrep,
+  gnused,
   gst_all_1,
   fuse3,
+  libdrmtap,
+  libglvnd,
   libxtst,
   libaom,
   libopus,
@@ -21,12 +30,21 @@
   pam,
   makeDesktopItem,
   nix-update-script,
+  procps,
+  python3,
+  runCommand,
   rustPlatform,
   libayatana-appindicator,
   rustc,
   rustfmt,
+  stdenv,
+  systemd,
+  testers,
+  util-linux,
+  which,
   xdotool,
   xdg-user-dirs,
+  xdg-utils,
   pipewire,
   cargo-expand,
   yq,
@@ -67,6 +85,7 @@ let
   };
 
   sharedLibraryExt = rustc.stdenv.hostPlatform.extensions.sharedLibrary;
+  drmtapLibrary = "${lib.getLib libdrmtap}/lib/libdrmtap.so.0";
 
 in
 flutter329.buildFlutterApplication (finalAttrs: {
@@ -116,6 +135,8 @@ flutter329.buildFlutterApplication (finalAttrs: {
     "flutter"
     "hwcodec"
     "linux-pkg-config"
+    "drm"
+    "drm-wake"
   ];
 
   nativeBuildInputs = [
@@ -166,6 +187,8 @@ flutter329.buildFlutterApplication (finalAttrs: {
 
   patches = [
     ./make-build-reproducible.patch
+    ./reenter-wrapper.patch
+    ./plasmalogin.patch
   ];
 
   prepareBuildRunner = ''
@@ -177,6 +200,15 @@ flutter329.buildFlutterApplication (finalAttrs: {
   '';
 
   postPatch = ''
+    # The root service loads the capture library by absolute path.
+    substituteInPlace libs/scrap/src/common/drmtap_dl.rs \
+      --replace-fail '/usr/lib/rustdesk/libdrmtap.so.0' '${drmtapLibrary}'
+    substituteInPlace src/platform/linux.rs \
+      --replace-fail '@rustdesk-wrapper@' '${placeholder "out"}/bin/rustdesk'
+    # Match the extended_text version in pubspec.lock.json.
+    substituteInPlace flutter/pubspec.yaml \
+      --replace-fail 'extended_text: 14.0.0' 'extended_text: 15.0.2'
+
     cd flutter
     if [ $cargoDepsCopy ]; then # That will be inherited to buildDartPackage and it doesn't have cargoDepsCopy
       substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
@@ -224,13 +256,46 @@ flutter329.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "${addDriverRunpath.driverLink}/lib"
+    "${lib.makeLibraryPath [ libglvnd ]}:${addDriverRunpath.driverLink}/lib"
+    # Use the host's setuid wrappers for sudo/su on NixOS.
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath [ xdg-user-dirs ])
+    "/run/wrappers/bin:${
+      lib.makeBinPath [
+        systemd
+        procps
+        coreutils
+        findutils
+        util-linux
+        getent
+        gawk
+        gnugrep
+        gnused
+        which
+        xdg-utils
+        xdg-user-dirs
+      ]
+    }"
   ];
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    rustLibrary="$out/app/$pname/lib/librustdesk.so"
+    test -x "$out/bin/rustdesk"
+    grep -aFq '${drmtapLibrary}' "$rustLibrary"
+    grep -aFq 'enable-drm-display-wake' "$rustLibrary"
+    grep -aFq "$out/bin/rustdesk" "$rustLibrary"
+    if grep -aFq '/usr/lib/rustdesk/libdrmtap.so.0' "$rustLibrary"; then
+      echo 'Unpatched DRM loader path in RustDesk' >&2
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "rustdesk";
@@ -267,7 +332,33 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      greeter =
+        let
+          source = applyPatches {
+            inherit (finalAttrs) src patches;
+          };
+        in
+        runCommand "rustdesk-wayland-greeter-test"
+          {
+            nativeBuildInputs = [
+              python3
+              rustc
+              stdenv.cc
+            ];
+          }
+          ''
+            python3 ${./greeter_test.py} ${source}
+            touch "$out"
+          '';
+    };
+  };
 
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
diff --git a/pkgs/by-name/ru/rustdesk-flutter/plasmalogin.patch b/pkgs/by-name/ru/rustdesk-flutter/plasmalogin.patch
new file mode 100644
index 000000000000..7187d6f78b62
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/plasmalogin.patch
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
diff --git a/pkgs/by-name/ru/rustdesk-flutter/reenter-wrapper.patch b/pkgs/by-name/ru/rustdesk-flutter/reenter-wrapper.patch
new file mode 100644
index 000000000000..982d55cf91e1
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/reenter-wrapper.patch
@@ -0,0 +1,19 @@
+sudo removes loader env vars when starting a desktop session process.
+Re-enter the Nix wrapper to restore library and executable paths.
+The wrapper execs the same ELF and preserves the DRM IPC peer
+exec check.
+
+diff --git a/src/platform/linux.rs b/src/platform/linux.rs
+--- a/src/platform/linux.rs
++++ b/src/platform/linux.rs
+@@ -1813,7 +1813,9 @@ where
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
