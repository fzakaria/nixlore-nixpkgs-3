From: "neolouker" <neolouker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimstack: 1.2.1 -> 1.3.0
Date: Sat, 02 Jan 2027 07:25:33 +0000
Message-ID: <610467.patch.6a498753c897@nixpkgs.nixlore.dev>
In-Reply-To: <610467@nixpkgs.nixlore.dev>
References: <610467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610467/commits/6a498753c89715983622161180c5c3df1d96d6b0
X-GitHub-Login: neolouker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the desktop integration and Steam runner patches for 1.3.0.
Drop the obsolete texture comparison layout patch.

Link against Nixpkgs SQLite for RimSort metadata support. Use Noto
for Linux layout tests and narrow the Darwin test exclusions to the
remaining platform-specific failures.

Changelog: https://github.com/TheForgotten69/RimStack/releases/tag/v1.3.0
---
 .../ri/rimstack/disable-desktop-install.patch |   6 +-
 .../ri/rimstack/fix-compare-layout.patch      |  20 ---
 pkgs/by-name/ri/rimstack/package.nix          | 117 ++++++++++--------
 pkgs/by-name/ri/rimstack/steam-run.patch      |  18 +--
 4 files changed, 80 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/ri/rimstack/fix-compare-layout.patch

diff --git a/pkgs/by-name/ri/rimstack/disable-desktop-install.patch b/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
index 57d6e094d13b..974347065f24 100644
--- a/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
+++ b/pkgs/by-name/ri/rimstack/disable-desktop-install.patch
@@ -2,7 +2,7 @@ Use the packaged desktop entry. The entry written at runtime would point
 directly to the executable inside the Nix wrapper.
 
 diff --git a/crates/app/src/main.rs b/crates/app/src/main.rs
-index a2d80e1..20ca530 100644
+index 742560c..90a4974 100644
 --- a/crates/app/src/main.rs
 +++ b/crates/app/src/main.rs
 @@ -5,38 +5,6 @@ use rimstack_core::said;
@@ -44,8 +44,8 @@ index a2d80e1..20ca530 100644
  /// `rimstack --steamworks=subscribe:1,2`; exits 0 when Steam took the requests.
  fn steamworks(app: &App, request: &str) -> std::process::ExitCode {
      use rimstack_core::base::error::Error;
-@@ -90,10 +58,6 @@ fn main() -> std::process::ExitCode {
-             early.library();
+@@ -98,10 +66,6 @@ fn main() -> std::process::ExitCode {
+             }
          });
      }
 -    #[cfg(target_os = "linux")]
diff --git a/pkgs/by-name/ri/rimstack/fix-compare-layout.patch b/pkgs/by-name/ri/rimstack/fix-compare-layout.patch
deleted file mode 100644
index 67cfeafb0ae1..000000000000
--- a/pkgs/by-name/ri/rimstack/fix-compare-layout.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-Wrap the controls in narrow comparison panes.
-
-diff --git a/crates/app/src/ui/mods/compare.rs b/crates/app/src/ui/mods/compare.rs
-index 4f73ed7..e2ff711 100644
---- a/crates/app/src/ui/mods/compare.rs
-+++ b/crates/app/src/ui/mods/compare.rs
-@@ -471,9 +471,12 @@ impl Render for CompareView {
-                     .child(
-                         div()
-                             .flex()
-+                            .flex_wrap()
-+                            .flex_none()
-                             .items_center()
-                             .gap(theme::GAP)
--                            .h(theme.header())
-+                            .min_h(theme.header())
-+                            .py(theme::GAP_SMALL)
-                             .pl(theme::GAP_CARD)
-                             .pr(theme::GAP_LARGE)
-                             .child(
diff --git a/pkgs/by-name/ri/rimstack/package.nix b/pkgs/by-name/ri/rimstack/package.nix
index 308e5487dd26..f63156d211f6 100644
--- a/pkgs/by-name/ri/rimstack/package.nix
+++ b/pkgs/by-name/ri/rimstack/package.nix
@@ -4,7 +4,6 @@
   rustPlatform,
   fetchFromGitHub,
   coreutils,
-  dejavu_fonts,
   fontconfig,
   freetype,
   git,
@@ -15,13 +14,15 @@
   libxcb,
   libxkbcommon,
   makeBinaryWrapper,
-  makeFontsConf,
   nix-update-script,
+  noto-fonts,
   openssh,
   pkg-config,
+  sqlite,
   steam-run-free,
   vulkan-loader,
   wayland,
+  writeText,
   xdg-utils,
 }:
 
@@ -33,10 +34,27 @@ let
   externalRunner = steam-run-free.override { privateTmp = false; };
   # Keep Git's macOS Keychain credential helper.
   gitForMods = if stdenv.hostPlatform.isDarwin then git else gitMinimal;
+
+  testFontconfig = writeText "rimstack-test-fonts.conf" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+    <fontconfig>
+      <dir>${noto-fonts}</dir>
+      <cachedir prefix="xdg">fontconfig</cachedir>
+      <alias>
+        <family>sans-serif</family>
+        <prefer><family>Noto Sans</family></prefer>
+      </alias>
+      <alias>
+        <family>monospace</family>
+        <prefer><family>Noto Sans Mono</family></prefer>
+      </alias>
+    </fontconfig>
+  '';
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rimstack";
-  version = "1.2.1";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -44,14 +62,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "TheForgotten69";
     repo = "RimStack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LlAtYwHUQgoVG+9PP4ghexfEvyaDqidiTsKqitFT5y4=";
+    hash = "sha256-48/kw3Nh0+Jb3wYjgp9xW9ai0XtE1Uzf/Ft1xtc3b2w=";
   };
 
-  cargoHash = "sha256-7XmStLxTFc+tnuhNgKa/MasIEAxUi3YVUvR5u9rNbVw=";
+  cargoHash = "sha256-gXXenNCWsM9wtIWrGp3uKZA6og5/UxaBo8yXJXCWFKc=";
 
   patches = [
     ./disable-desktop-install.patch
-    ./fix-compare-layout.patch
     ./steam-run.patch
   ];
 
@@ -64,26 +81,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # This load-order test uses the Linux-only made_up fixture.
-      substituteInPlace crates/app/src/workspace/load_order/tests.rs \
+      substituteInPlace crates/app/src/workspace/load_order/tests/together.rs \
         --replace-fail $'#[cfg(unix)]\n#[test]\nfn mods_activated_together' \
                        $'#[cfg(target_os = "linux")]\n#[test]\nfn mods_activated_together'
+
+      # On macOS these shortcuts use Command.
+      substituteInPlace crates/app/src/ui/mods/tests.rs \
+        --replace-fail 'simulate_keystrokes("ctrl-f")' 'simulate_keystrokes("cmd-f")'
+      substituteInPlace crates/app/src/ui/widget_tests.rs \
+        --replace-fail 'simulate_keystrokes("up up ctrl-z")' 'simulate_keystrokes("up up cmd-z")' \
+        --replace-fail 'simulate_keystrokes("ctrl-a ctrl-c backspace")' 'simulate_keystrokes("cmd-a cmd-c backspace")'
     '';
 
   nativeBuildInputs = [
     makeBinaryWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+    pkg-config
+  ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
     freetype
     libxcb
     libxkbcommon
   ];
 
+  # Override rusqlite's bundled feature to link against Nixpkgs' SQLite.
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+
   # The Nix Darwin SDK does not include the Metal shader compiler.
   buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui_platform/runtime_shaders" ];
 
+  # The HTTP cache test starts a server on loopback.
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     gitForMods
   ]
@@ -91,47 +124,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchShebangs --build tools/fixture-game.sh tools/fixture-downloads.sh
-    export FONTCONFIG_FILE="${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}"
+    # Upstream's Linux CI uses Noto for the layout tests.
+    export FONTCONFIG_FILE="${testFontconfig}"
   '';
 
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    # This test compares path spelling on a case-insensitive filesystem.
-    "--skip=rimworld::about::tests::about_is_located_whatever_its_case"
-    # These tests use Linux installation paths with the host's OS detection.
-    "--skip=rimworld::paths::tests::game_in_a_second_library_is_found_and_symlinked_roots_count_once"
-    "--skip=rimworld::paths::tests::library_listing_the_app_beats_a_stale_copy"
-    "--skip=rimworld::paths::tests::native_install_is_found"
-    "--skip=rimworld::paths::tests::proton_settings_are_found"
-    "--skip=rimworld::paths::tests::steam_s_list_of_libraries_is_read_from_either_place_it_keeps_it"
-    # SteamCMD is disabled upstream on macOS.
-    "--skip=sources::redownload::tests::a_download_is_taken_from_this_run_s_own_folder_when_steamcmd_says_it_succeeded"
-    "--skip=sources::redownload::tests::an_earlier_download_left_in_the_scratch_is_not_taken_for_a_failed_one"
-    "--skip=sources::redownload::tests::one_run_tells_each_item_s_own_outcome"
-    "--skip=sources::redownload::tests::only_a_number_is_asked_of_steamcmd"
-    "--skip=sources::redownload::tests::steamcmd_is_run_with_a_home_of_its_own_never_the_user_s"
-    # These tests initialize AppKit on a Cargo test thread.
-    "--skip=jobs::tests::a_wait_starts_again_when_the_lane_is_asked_again"
-    "--skip=jobs::tests::an_answer_asked_again_meanwhile_is_dropped"
-    "--skip=jobs::tests::quiet_waits_asked_in_a_burst_end_once_after_the_last"
-    "--skip=ui::counts::tests::a_change_draws_again_the_views_that_read_the_counts_alone"
-    "--skip=ui::fork_tests::a_cached_view_updated_without_notice_is_not_drawn_again_with_the_view_around_it"
-    "--skip=ui::fork_tests::a_notified_view_is_drawn_again_alone"
-    "--skip=ui::fork_tests::a_refresh_asked_while_drawn_is_dropped_and_redraw_after_is_not"
-    "--skip=ui::fork_tests::a_task_dropped_never_finishes"
-    "--skip=ui::fork_tests::a_view_not_notified_is_not_drawn_again_with_the_view_around_it"
-    "--skip=ui::layout_checks::the_hint_is_let_go_on_a_press_a_key_or_the_wheel"
-    "--skip=ui::layout_checks::the_mods_tab_fits_the_first_window_at_every_text_size"
-    "--skip=ui::layout_checks::the_mods_tab_fits_the_smallest_window_at_every_text_size"
-    "--skip=ui::layout_checks::the_status_bar_tells_the_first_line_of_the_tip_pointed_at"
-    "--skip=ui::settings::tests::a_choice_of_many_ends_before_the_way_back_to_its_default"
-    "--skip=ui::settings::tests::every_part_of_settings_fits_at_every_text_size"
-    "--skip=ui::thumbs::tests::rows_ahead_wait_behind_the_rows_in_view_and_gain_a_view_once_shown"
-    "--skip=ui::widget_tests::a_view_that_asks_while_it_is_drawn_is_drawn_again_after"
-    # The test sends Ctrl+F on Darwin, where the application uses Cmd+F.
-    "--skip=ui::mods::tests::typing_in_the_filter_narrows_both_lists_and_clearing_it_shows_all"
-    # The render loop can advance the scroll before the immediate assertion.
-    "--skip=ui::mods::tests::a_wheel_notch_glides_three_lines_down"
-  ];
+  checkFlags =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      # This process-detection test passes outside the Nix build sandbox.
+      "--skip=workspace::load_order::tests::nothing_is_saved_while_the_game_runs"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # These tests initialize AppKit on a Cargo test thread.
+      "--skip=jobs::tests::a_wait_starts_again_when_the_lane_is_asked_again"
+      "--skip=jobs::tests::an_answer_asked_again_meanwhile_is_dropped"
+      "--skip=jobs::tests::quiet_waits_asked_in_a_burst_end_once_after_the_last"
+      "--skip=ui::counts::tests::a_change_draws_again_the_views_that_read_the_counts_alone"
+      "--skip=ui::fork_tests::"
+      "--skip=ui::layout_checks::the_hint_is_let_go_on_a_press_a_key_or_the_wheel"
+      "--skip=ui::layout_checks::the_mods_tab_fits_the_first_window_at_every_text_size"
+      "--skip=ui::layout_checks::the_mods_tab_fits_the_smallest_window_at_every_text_size"
+      "--skip=ui::layout_checks::the_status_bar_tells_the_first_line_of_the_tip_pointed_at"
+      "--skip=ui::settings::tests::a_choice_of_many_ends_before_the_way_back_to_its_default"
+      "--skip=ui::settings::tests::every_part_of_settings_fits_at_every_text_size"
+      "--skip=ui::thumbs::tests::rows_ahead_wait_behind_the_rows_in_view_and_gain_a_view_once_shown"
+      "--skip=ui::widget_tests::a_view_that_asks_while_it_is_drawn_is_drawn_again_after"
+      # The render loop can advance the scroll before the immediate assertion.
+      "--skip=ui::mods::tests::a_wheel_notch_glides_three_lines_down"
+    ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 crates/app/assets/rimstack.desktop $out/share/applications/rimstack.desktop
diff --git a/pkgs/by-name/ri/rimstack/steam-run.patch b/pkgs/by-name/ri/rimstack/steam-run.patch
index bb67129e61a6..e3e0f79e62eb 100644
--- a/pkgs/by-name/ri/rimstack/steam-run.patch
+++ b/pkgs/by-name/ri/rimstack/steam-run.patch
@@ -1,10 +1,10 @@
 Run SteamCMD and RimWorld in steam-run's FHS environment.
 
 diff --git a/crates/core/src/base/program.rs b/crates/core/src/base/program.rs
-index 39cdcf0..b89d4f8 100644
+index d3dcf07..ecdf7c2 100644
 --- a/crates/core/src/base/program.rs
 +++ b/crates/core/src/base/program.rs
-@@ -20,6 +20,17 @@ pub fn command(program: impl AsRef<OsStr>) -> Command {
+@@ -23,6 +23,17 @@ pub fn command(program: impl AsRef<OsStr>) -> Command {
      command
  }
 
@@ -23,28 +23,28 @@ index 39cdcf0..b89d4f8 100644
  fn without_window(command: &mut Command) {
      use std::os::windows::process::CommandExt;
 diff --git a/crates/core/src/sources/maintenance.rs b/crates/core/src/sources/maintenance.rs
-index 03f5eac..ddad65d 100644
+index f865527..0ee8577 100644
 --- a/crates/core/src/sources/maintenance.rs
 +++ b/crates/core/src/sources/maintenance.rs
-@@ -198,7 +198,7 @@ pub fn arguments(line: &str) -> Vec<String> {
+@@ -207,7 +207,7 @@ pub fn arguments(line: &str) -> Vec<String> {
  pub fn start_game(game_dir: &Path, arguments: &str) -> Result<()> {
      let program = game_program(game_dir)
-         .ok_or_else(|| Error::program(said!("the game's program was not found in its folder")))?;
+         .ok_or_else(|| Error::program(said!("RimWorld executable missing from the game folder")))?;
 -    std::process::Command::new(&program)
 +    crate::base::program::command_with_launcher(&program)
          .args(self::arguments(arguments))
          .current_dir(game_dir)
          .spawn()
 diff --git a/crates/core/src/sources/redownload.rs b/crates/core/src/sources/redownload.rs
-index 075171d..47bef1f 100644
+index 531f170..cf67d15 100644
 --- a/crates/core/src/sources/redownload.rs
 +++ b/crates/core/src/sources/redownload.rs
-@@ -230,7 +230,7 @@ pub fn fetch_all(steamcmd: &Path, ids: &[String], scratch: &Path) -> Fetched {
-     // A home of its own: with the user's, SteamCMD writes over Steam's list of library folders.
+@@ -213,7 +213,7 @@ pub fn fetch_all(steamcmd: &Path, ids: &[String], scratch: &Path) -> Fetched {
+     // macOS' own folder lookups pass over HOME and read CFFIXED_USER_HOME.
      let home = scratch.join("home");
      let _ = std::fs::create_dir_all(&home);
 -    let mut command = crate::base::program::command(steamcmd);
 +    let mut command = crate::base::program::command_with_launcher(steamcmd);
      command
          .env("HOME", &home)
-         .env_remove("XDG_DATA_HOME")
+         .env("CFFIXED_USER_HOME", &home)
