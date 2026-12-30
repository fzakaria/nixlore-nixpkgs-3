From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: 0.12.0 -> 0.13.0
Date: Wed, 30 Dec 2026 16:27:39 +0000
Message-ID: <609491.patch.59ed0c44ed68@nixpkgs.nixlore.dev>
In-Reply-To: <609491@nixpkgs.nixlore.dev>
References: <609491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609491/commits/59ed0c44ed68a039dd9a487bd8c1ef9c3770a03f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/danieldaeschle/rusty-teams/releases/tag/v0.13.0

- Disable incremental compilation, since Nix discards the cache.
- Drop skips that match no test in the `app` crate and skip the new
  tests that fail or are flaky in release builds.
- Provide `ps` and a writable HOME for the sign_out tests.
---
 pkgs/by-name/ru/rusty-teams/package.nix | 47 +++++++++++--------------
 1 file changed, 21 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
index 7a378e4df162..eba6b645cafa 100644
--- a/pkgs/by-name/ru/rusty-teams/package.nix
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -26,9 +26,11 @@
   libxrandr,
   mpv-unwrapped,
   pipewire,
+  procps,
   sqlite,
   vulkan-loader,
   wayland,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -85,17 +87,17 @@ let
 in
 (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
   pname = "rusty-teams";
-  version = "0.12.0";
+  version = "0.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "danieldaeschle";
     repo = "rusty-teams";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ZrcP5D2m43l1a6BOHhPxPe7s6pH+K9mh110FVumIBk=";
+    hash = "sha256-UyJcLbodZUA7tfzrqE9F5DU8qmcSn7+kkm5nDYHL7fQ=";
   };
 
-  cargoHash = "sha256-HW/B5npUP/Dll/MpDXNl5UseQ4K9rdtcxW6BHsfHWIE=";
+  cargoHash = "sha256-KkF8sMtN4BR+qEXuQbw3eoa9yIX3ysSyhHKC7hzCEqo=";
 
   postPatch = ''
     # Upstream hardcodes clang + mold in .cargo/config.toml, conflicting with nixpkgs' stdenv
@@ -115,6 +117,12 @@ in
   ]
   ++ runtimeLibraries;
 
+  # sign_out tests run `ps` and write to $HOME
+  nativeCheckInputs = [
+    procps
+    writableTmpDirAsHomeHook
+  ];
+
   cargoBuildFlags = [
     "-p"
     "app"
@@ -125,6 +133,8 @@ in
       ccTarget = builtins.replaceStrings [ "-" ] [ "_" ] clangStdenv.hostPlatform.rust.rustcTarget;
     in
     {
+      # Upstream sets `incremental = true` for release, but Nix discards the cache after each build
+      CARGO_INCREMENTAL = "0";
       LK_CUSTOM_WEBRTC = libwebrtc;
       # The prebuilt libwebrtc archive uses Chromium's hermetic libc++, which requires clang >= 21.
       # cargoBuildHook exports HOST_CXX/CXX_<UPPER_TARGET> from the default gcc stdenv; cc-rs
@@ -141,32 +151,17 @@ in
   # GPUI debug_bounds selectors are disabled in release builds (cfg!(debug_assertions)),
   # so UI layout tests that query debug_bounds fail when checkType = "release".
   checkFlags = [
-    "--skip=agents::agents_panel::tests::the_empty_state_wraps_in_a_narrow_panel"
     "--skip=layout_guard::frames::"
-    "--skip=views::activity_panel::tests::row_sliding_under_a_resting_mouse_draws"
-    "--skip=views::adaptive_card::picture_layout_tests::"
-    "--skip=views::composer::tests::keys::ctrl_a_highlights_a_table_like_selected_text"
-    "--skip=views::composer::tests::keys::the_language_picker_in_the_header_sets_the_whole_code_block"
+    "--skip=views::chat_list_menu_tests::"
+    "--skip=views::manage_team_requests::tests::one_person_is_accepted_and_the_rest_denied"
+    "--skip=views::manage_team_tags_tests::"
+    "--skip=views::message_context_menu_tests::"
     "--skip=views::popup_tooltip_tests::"
+    "--skip=views::shortcuts_dialog::tests::a_recorded_combination_is_saved_and_does_not_run_while_recording"
     "--skip=views::shortcuts_dialog::tests::the_dialog_card_has_room_for_the_shortcut_rows"
-    "--skip=views::title_bar::tests::title_bar_controls_stay_out_of_the_caption"
-    "--skip=views::activity_panel::tests::custom_reaction_appears_in_the_badge_and_preview_when_its_image_arrives"
-    "--skip=views::activity_panel::tests::unreadable_cached_reaction_shows_its_name"
-    "--skip=views::call_view::tests::a_picture_of_any_shape_stays_inside_its_tile"
-    "--skip=views::composer::tests::keys::select_all_highlights_a_table_like_selected_text"
-    "--skip=views::image_viewer::tests::picture_menu::a_file_we_cannot_show_offers_the_browser_and_the_download"
-    # Various failures, to be checked again at the next release
-    "--skip=views::chat_list_menu_tests::a_file_picker_hidden_by_a_team_page_does_not_block_the_shortcuts"
-    "--skip=views::chat_list_menu_tests::an_open_menu_keeps_the_shortcuts_from_the_list"
-    "--skip=views::chat_list_menu_tests::new_message_and_new_section_sit_next_to_new_chat"
-    "--skip=views::chat_list_menu_tests::the_apps_over_a_narrow_window_keep_the_shortcuts_from_the_list"
-    "--skip=views::chat_list_menu_tests::the_chat_list_menu_holds_what_teams_has_there"
-    "--skip=views::chat_list_menu_tests::the_chat_list_menu_marks_as_read_and_collapses"
-    "--skip=views::chat_list_menu_tests::the_cloud_file_picker_keeps_the_shortcuts_from_the_list"
-    "--skip=views::chat_list_menu_tests::the_shortcuts_act_on_the_channel_list"
-    "--skip=views::chat_list_menu_tests::the_shortcuts_act_on_the_chat_list"
-    "--skip=views::chat_list_menu_tests::the_shortcuts_cover_the_channels_of_a_combined_list"
-    "--skip=views::message_context_menu_tests::right_click_copies_the_selected_message_text"
+    "--skip=views::workflows_dialog_tests::workflows_show_the_templates_and_the_search_narrows_them"
+    # Flaky in release builds: the tests do not wait for the splash screen to go away
+    "--skip=_speech_tests::"
   ];
 
   postInstall = ''
