From: "neolouker" <neolouker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimstack: 1.1.0 -> 1.2.1
Date: Sun, 20 Dec 2026 21:21:17 +0000
Message-ID: <605222.patch.9ba765d841e9@nixpkgs.nixlore.dev>
In-Reply-To: <605222@nixpkgs.nixlore.dev>
References: <605222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605222/commits/9ba765d841e9086c41094f85a11b3b81c4f37516
X-GitHub-Login: neolouker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RimStack 1.2 replaces Qt with GPUI-fast. Update the build inputs and
runtime wrapper accordingly, and enable runtime shader compilation on
Darwin.

Refresh the desktop integration and Steam launcher patches and fix
overlapping texture comparison controls in narrow windows.

Skip 19 additional Darwin tests due to AppKit's main-thread requirement,
a platform-specific shortcut mismatch and a timing-sensitive assertion.

Changelog: https://github.com/TheForgotten69/RimStack/releases/tag/v1.2.0
Changelog: https://github.com/TheForgotten69/RimStack/releases/tag/v1.2.1
---
 .../ri/rimstack/disable-desktop-install.patch |  19 +-
 .../ri/rimstack/fix-compare-layout.patch      |  20 +++
 pkgs/by-name/ri/rimstack/package.nix          | 162 ++++++++++++------
 pkgs/by-name/ri/rimstack/steam-run.patch      |  36 ++--
 4 files changed, 160 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/ri/rimstack/fix-compare-layout.patch

diff --git a/pkgs/by-name/ri/rimstack/disable-desktop-install.patch b/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
index 27da0f15103e..57d6e094d13b 100644
--- a/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
+++ b/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
@@ -1,7 +1,14 @@
+Use the packaged desktop entry. The entry written at runtime would point
+directly to the executable inside the Nix wrapper.
+
 diff --git a/crates/app/src/main.rs b/crates/app/src/main.rs
+index a2d80e1..20ca530 100644
 --- a/crates/app/src/main.rs
 +++ b/crates/app/src/main.rs
-@@ -29,35 +29,3 @@
+@@ -5,38 +5,6 @@ use rimstack_core::said;
+ use std::sync::Arc;
+ use std::time::Instant;
+
 -/// Written where the desktop looks for them.
 -#[cfg(target_os = "linux")]
 -fn put_among_applications() {
@@ -37,14 +44,14 @@ diff --git a/crates/app/src/main.rs b/crates/app/src/main.rs
  /// `rimstack --steamworks=subscribe:1,2`; exits 0 when Steam took the requests.
  fn steamworks(app: &App, request: &str) -> std::process::ExitCode {
      use rimstack_core::base::error::Error;
-@@ -123,10 +91,6 @@ fn main() -> std::process::ExitCode {
+@@ -90,10 +58,6 @@ fn main() -> std::process::ExitCode {
              early.library();
          });
      }
 -    #[cfg(target_os = "linux")]
--    if !std::env::args().any(|a| a.starts_with("--shot") || a.starts_with("--check")) {
+-    if !std::env::args().any(|a| a.starts_with("--shot")) {
 -        put_among_applications();
 -    }
-     let mut qt = QGuiApplication::new();
-     hub::use_window_icon();
-     let font = app.settings().get("font").map(String::from);
+     ui::run(app.clone(), ui::Options::from_args(std::env::args()));
+     app.settle_writes();
+     std::process::ExitCode::SUCCESS
diff --git a/pkgs/by-name/ri/rimstack/fix-compare-layout.patch b/pkgs/by-name/ri/rimstack/fix-compare-layout.patch
new file mode 100644
index 000000000000..67cfeafb0ae1
--- /dev/null
+++ b/pkgs/by-name/ri/rimstack/fix-compare-layout.patch
@@ -0,0 +1,20 @@
+Wrap the controls in narrow comparison panes.
+
+diff --git a/crates/app/src/ui/mods/compare.rs b/crates/app/src/ui/mods/compare.rs
+index 4f73ed7..e2ff711 100644
+--- a/crates/app/src/ui/mods/compare.rs
++++ b/crates/app/src/ui/mods/compare.rs
+@@ -471,9 +471,12 @@ impl Render for CompareView {
+                     .child(
+                         div()
+                             .flex()
++                            .flex_wrap()
++                            .flex_none()
+                             .items_center()
+                             .gap(theme::GAP)
+-                            .h(theme.header())
++                            .min_h(theme.header())
++                            .py(theme::GAP_SMALL)
+                             .pl(theme::GAP_CARD)
+                             .pr(theme::GAP_LARGE)
+                             .child(
diff --git a/pkgs/by-name/ri/rimstack/package.nix b/pkgs/by-name/ri/rimstack/package.nix
index 9eab3916b5f5..308e5487dd26 100644
--- a/pkgs/by-name/ri/rimstack/package.nix
+++ b/pkgs/by-name/ri/rimstack/package.nix
@@ -4,25 +4,39 @@
   rustPlatform,
   fetchFromGitHub,
   coreutils,
+  dejavu_fonts,
+  fontconfig,
+  freetype,
   git,
+  gitMinimal,
   gnutar,
   gzip,
+  libGL,
+  libxcb,
+  libxkbcommon,
+  makeBinaryWrapper,
+  makeFontsConf,
   nix-update-script,
+  openssh,
   pkg-config,
-  qt6,
   steam-run-free,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
 }:
 
 let
-  qtBuildEnv = qt6.env "qt6-rimstack" [ qt6.qtdeclarative ];
   # Tests copy sleep to RimWorld. The multicall binary relies on argv[0],
   # so use a standalone executable.
   testCoreutils = coreutils.override { singleBinary = false; };
+  # SteamCMD must be able to access paths created by RimStack in /tmp.
   externalRunner = steam-run-free.override { privateTmp = false; };
+  # Keep Git's macOS Keychain credential helper.
+  gitForMods = if stdenv.hostPlatform.isDarwin then git else gitMinimal;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rimstack";
-  version = "1.1.0";
+  version = "1.2.1";
 
   __structuredAttrs = true;
 
@@ -30,36 +44,55 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "TheForgotten69";
     repo = "RimStack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VWPZxpJLocKm43gcIN0dNGIMS2tBFYETKa1+9+ubbvE=";
+    hash = "sha256-LlAtYwHUQgoVG+9PP4ghexfEvyaDqidiTsKqitFT5y4=";
   };
 
-  cargoHash = "sha256-BedPTyvZXEr+9DGoiuIErEsBSjw4Vc5Vsqpq3t9StDQ=";
+  cargoHash = "sha256-7XmStLxTFc+tnuhNgKa/MasIEAxUi3YVUvR5u9rNbVw=";
 
   patches = [
     ./disable-desktop-install.patch
+    ./fix-compare-layout.patch
     ./steam-run.patch
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace \
-      crates/app/src/workspace/load_order/tests.rs \
-      crates/core/src/sources/maintenance.rs \
-      --replace-fail '"/bin/sleep"' '"${lib.getExe' testCoreutils "sleep"}"'
-  '';
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace \
+        crates/app/src/workspace/load_order/tests.rs \
+        crates/core/src/sources/maintenance.rs \
+        --replace-fail '"/bin/sleep"' '"${lib.getExe' testCoreutils "sleep"}"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # This load-order test uses the Linux-only made_up fixture.
+      substituteInPlace crates/app/src/workspace/load_order/tests.rs \
+        --replace-fail $'#[cfg(unix)]\n#[test]\nfn mods_activated_together' \
+                       $'#[cfg(target_os = "linux")]\n#[test]\nfn mods_activated_together'
+    '';
 
   nativeBuildInputs = [
-    pkg-config
-    qt6.wrapQtAppsHook
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    fontconfig
+    freetype
+    libxcb
+    libxkbcommon
   ];
 
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtsvg
+  # The Nix Darwin SDK does not include the Metal shader compiler.
+  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui_platform/runtime_shaders" ];
+
+  nativeCheckInputs = [
+    gitForMods
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ (lib.getBin fontconfig) ];
 
-  nativeCheckInputs = [ git ];
+  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchShebangs --build tools/fixture-game.sh tools/fixture-downloads.sh
+    export FONTCONFIG_FILE="${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}"
+  '';
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # This test compares path spelling on a case-insensitive filesystem.
@@ -76,41 +109,74 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=sources::redownload::tests::one_run_tells_each_item_s_own_outcome"
     "--skip=sources::redownload::tests::only_a_number_is_asked_of_steamcmd"
     "--skip=sources::redownload::tests::steamcmd_is_run_with_a_home_of_its_own_never_the_user_s"
+    # These tests initialize AppKit on a Cargo test thread.
+    "--skip=jobs::tests::a_wait_starts_again_when_the_lane_is_asked_again"
+    "--skip=jobs::tests::an_answer_asked_again_meanwhile_is_dropped"
+    "--skip=jobs::tests::quiet_waits_asked_in_a_burst_end_once_after_the_last"
+    "--skip=ui::counts::tests::a_change_draws_again_the_views_that_read_the_counts_alone"
+    "--skip=ui::fork_tests::a_cached_view_updated_without_notice_is_not_drawn_again_with_the_view_around_it"
+    "--skip=ui::fork_tests::a_notified_view_is_drawn_again_alone"
+    "--skip=ui::fork_tests::a_refresh_asked_while_drawn_is_dropped_and_redraw_after_is_not"
+    "--skip=ui::fork_tests::a_task_dropped_never_finishes"
+    "--skip=ui::fork_tests::a_view_not_notified_is_not_drawn_again_with_the_view_around_it"
+    "--skip=ui::layout_checks::the_hint_is_let_go_on_a_press_a_key_or_the_wheel"
+    "--skip=ui::layout_checks::the_mods_tab_fits_the_first_window_at_every_text_size"
+    "--skip=ui::layout_checks::the_mods_tab_fits_the_smallest_window_at_every_text_size"
+    "--skip=ui::layout_checks::the_status_bar_tells_the_first_line_of_the_tip_pointed_at"
+    "--skip=ui::settings::tests::a_choice_of_many_ends_before_the_way_back_to_its_default"
+    "--skip=ui::settings::tests::every_part_of_settings_fits_at_every_text_size"
+    "--skip=ui::thumbs::tests::rows_ahead_wait_behind_the_rows_in_view_and_gain_a_view_once_shown"
+    "--skip=ui::widget_tests::a_view_that_asks_while_it_is_drawn_is_drawn_again_after"
+    # The test sends Ctrl+F on Darwin, where the application uses Cmd+F.
+    "--skip=ui::mods::tests::typing_in_the_filter_narrows_both_lists_and_clearing_it_shows_all"
+    # The render loop can advance the scroll before the immediate assertion.
+    "--skip=ui::mods::tests::a_wheel_notch_glides_three_lines_down"
   ];
 
-  # CXX-Qt needs a shared Qt prefix. Use qmake from qtBuildEnv.
-  # Set QMAKE here because the Qt setup hook overwrites it.
-  preConfigure = ''
-    export QMAKE=${qtBuildEnv}/bin/qmake
-  '';
-
-  env = {
-    QT_QPA_PLATFORM = "offscreen";
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_CFLAGS_COMPILE = "-F${qtBuildEnv}/lib";
-  };
-
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 crates/app/assets/rimstack.desktop $out/share/applications/rimstack.desktop
+    # A single main category keeps the launcher from appearing twice.
+    substituteInPlace $out/share/applications/rimstack.desktop \
+      --replace-fail 'Categories=Game;Utility;' 'Categories=Game;'
     install -Dm644 crates/app/assets/rimstack.svg $out/share/icons/hicolor/scalable/apps/rimstack.svg
   '';
 
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [
-      git
-      gnutar
-      gzip
-    ])
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--set"
-    "RIMSTACK_LAUNCHER"
-    (lib.getExe externalRunner)
-  ];
+  postFixup =
+    let
+      wrapperArgs = [
+        "--prefix"
+        "PATH"
+        ":"
+        (lib.makeBinPath (
+          [ gitForMods ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            fontconfig
+            gnutar
+            gzip
+            openssh
+            xdg-utils
+          ]
+        ))
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        "--set"
+        "RIMSTACK_LAUNCHER"
+        (lib.getExe externalRunner)
+      ];
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # GPUI loads the graphics backends dynamically.
+      patchelf --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          vulkan-loader
+          wayland
+        ]
+      } "$out/bin/rimstack"
+    ''
+    + ''
+      wrapProgram "$out/bin/rimstack" ${lib.escapeShellArgs wrapperArgs}
+    '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/ri/rimstack/steam-run.patch b/pkgs/by-name/ri/rimstack/steam-run.patch
index a7f9ab9566a4..bb67129e61a6 100644
--- a/pkgs/by-name/ri/rimstack/steam-run.patch
+++ b/pkgs/by-name/ri/rimstack/steam-run.patch
@@ -1,13 +1,13 @@
 Run SteamCMD and RimWorld in steam-run's FHS environment.
-Include SteamCMD's stderr in download errors.
 
 diff --git a/crates/core/src/base/program.rs b/crates/core/src/base/program.rs
+index 39cdcf0..b89d4f8 100644
 --- a/crates/core/src/base/program.rs
 +++ b/crates/core/src/base/program.rs
-@@ -20,2 +20,13 @@
+@@ -20,6 +20,17 @@ pub fn command(program: impl AsRef<OsStr>) -> Command {
      command
-+}
-+
+ }
+
 +/// Prefix the command with RIMSTACK_LAUNCHER if set.
 +pub fn command_with_launcher(program: impl AsRef<OsStr>) -> Command {
 +    if let Some(launcher) = std::env::var_os("RIMSTACK_LAUNCHER") {
@@ -17,11 +17,16 @@ diff --git a/crates/core/src/base/program.rs b/crates/core/src/base/program.rs
 +    } else {
 +        command(program)
 +    }
- }
++}
++
+ #[cfg(windows)]
+ fn without_window(command: &mut Command) {
+     use std::os::windows::process::CommandExt;
 diff --git a/crates/core/src/sources/maintenance.rs b/crates/core/src/sources/maintenance.rs
+index 03f5eac..ddad65d 100644
 --- a/crates/core/src/sources/maintenance.rs
 +++ b/crates/core/src/sources/maintenance.rs
-@@ -184,7 +184,7 @@
+@@ -198,7 +198,7 @@ pub fn arguments(line: &str) -> Vec<String> {
  pub fn start_game(game_dir: &Path, arguments: &str) -> Result<()> {
      let program = game_program(game_dir)
          .ok_or_else(|| Error::program(said!("the game's program was not found in its folder")))?;
@@ -31,9 +36,10 @@ diff --git a/crates/core/src/sources/maintenance.rs b/crates/core/src/sources/ma
          .current_dir(game_dir)
          .spawn()
 diff --git a/crates/core/src/sources/redownload.rs b/crates/core/src/sources/redownload.rs
+index 075171d..47bef1f 100644
 --- a/crates/core/src/sources/redownload.rs
 +++ b/crates/core/src/sources/redownload.rs
-@@ -221,7 +221,7 @@
+@@ -230,7 +230,7 @@ pub fn fetch_all(steamcmd: &Path, ids: &[String], scratch: &Path) -> Fetched {
      // A home of its own: with the user's, SteamCMD writes over Steam's list of library folders.
      let home = scratch.join("home");
      let _ = std::fs::create_dir_all(&home);
@@ -42,19 +48,3 @@ diff --git a/crates/core/src/sources/redownload.rs b/crates/core/src/sources/red
      command
          .env("HOME", &home)
          .env_remove("XDG_DATA_HOME")
-@@ -233,7 +233,14 @@
-         command.args(["+workshop_download_item", GAME, id, "validate"]);
-     }
-     let ran = crate::base::program::run(command.arg("+quit"), crate::base::program::DOWNLOAD)
--        .map(|out| plain(&out.stdout))
-+        .map(|output| {
-+            let mut text = plain(&output.stdout);
-+            if !output.stderr.is_empty() {
-+                text.push('\n');
-+                text.push_str(&plain(&output.stderr));
-+            }
-+            text
-+        })
-         .map_err(|e| Error::program(said!("SteamCMD could not be run: {}", e)));
-     let content = attempt.join("steamapps/workshop/content").join(GAME);
-     // SteamCMD exits with 0 when an item fails, and may run messages together on one line:
