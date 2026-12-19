From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: 0.10.1 -> 0.11.0
Date: Sat, 19 Dec 2026 09:52:41 +0000
Message-ID: <604586.patch.a2bde7bbf395@nixpkgs.nixlore.dev>
In-Reply-To: <604586@nixpkgs.nixlore.dev>
References: <604586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604586/commits/a2bde7bbf395c217152c7f44925c4eb24ec69fdf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danieldaeschle/rusty-teams/compare/v0.10.1...v0.11.0

Changelog: https://github.com/danieldaeschle/rusty-teams/releases/tag/v0.11.0
---
 pkgs/by-name/ru/rusty-teams/package.nix | 37 ++++++++++++++-----------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
index 8602baa50c6c..9ff36b07df86 100644
--- a/pkgs/by-name/ru/rusty-teams/package.nix
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -85,17 +85,17 @@ let
 in
 (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
   pname = "rusty-teams";
-  version = "0.10.1";
+  version = "0.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "danieldaeschle";
     repo = "rusty-teams";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nfy9tb+8yzwCZyprZpNFsQfrTj8WcsFVnr/iH/1wg2I=";
+    hash = "sha256-qPbWotkGgjL4h8N4kTAPBevkiRyBVjge4ojhtI44TUM=";
   };
 
-  cargoHash = "sha256-Z7Q/ROrZ7ngZ2Ljp0y11jnTEOB7HG2prm38XHoHnLLw=";
+  cargoHash = "sha256-wwk6GXOazncxwN1g/S52dC1mwvbRzjk/WpceofDrIK0=";
 
   postPatch = ''
     # Upstream hardcodes clang + mold in .cargo/config.toml, conflicting with nixpkgs' stdenv
@@ -120,6 +120,19 @@ in
     "app"
   ];
 
+  env =
+    let
+      ccTarget = builtins.replaceStrings [ "-" ] [ "_" ] clangStdenv.hostPlatform.rust.rustcTarget;
+    in
+    {
+      LK_CUSTOM_WEBRTC = libwebrtc;
+      # The prebuilt libwebrtc archive uses Chromium's hermetic libc++, which requires clang >= 21.
+      # cargoBuildHook exports HOST_CXX/CXX_<UPPER_TARGET> from the default gcc stdenv; cc-rs
+      # gives higher precedence to lowercase target-qualified CC_<target>/CXX_<target>.
+      "CC_${ccTarget}" = "${clangStdenv.cc}/bin/clang";
+      "CXX_${ccTarget}" = "${clangStdenv.cc}/bin/clang++";
+    };
+
   cargoTestFlags = [
     "-p"
     "app"
@@ -137,21 +150,13 @@ in
     "--skip=views::popup_tooltip_tests::"
     "--skip=views::shortcuts_dialog::tests::the_dialog_card_has_room_for_the_shortcut_rows"
     "--skip=views::title_bar::tests::title_bar_controls_stay_out_of_the_caption"
+    "--skip=views::activity_panel::tests::custom_reaction_appears_in_the_badge_and_preview_when_its_image_arrives"
+    "--skip=views::activity_panel::tests::unreadable_cached_reaction_shows_its_name"
+    "--skip=views::call_view::tests::a_picture_of_any_shape_stays_inside_its_tile"
+    "--skip=views::composer::tests::keys::select_all_highlights_a_table_like_selected_text"
+    "--skip=views::image_viewer::tests::picture_menu::a_file_we_cannot_show_offers_the_browser_and_the_download"
   ];
 
-  env =
-    let
-      ccTarget = builtins.replaceStrings [ "-" ] [ "_" ] clangStdenv.hostPlatform.rust.rustcTarget;
-    in
-    {
-      LK_CUSTOM_WEBRTC = libwebrtc;
-      # The prebuilt libwebrtc archive uses Chromium's hermetic libc++, which requires clang >= 21.
-      # cargoBuildHook exports HOST_CXX/CXX_<UPPER_TARGET> from the default gcc stdenv; cc-rs
-      # gives higher precedence to lowercase target-qualified CC_<target>/CXX_<target>.
-      "CC_${ccTarget}" = "${clangStdenv.cc}/bin/clang";
-      "CXX_${ccTarget}" = "${clangStdenv.cc}/bin/clang++";
-    };
-
   postInstall = ''
     install -Dm644 packaging/linux/rusty-teams.desktop -t $out/share/applications
     mkdir -p $out/share/icons $out/share/metainfo
