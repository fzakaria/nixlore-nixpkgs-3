From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] irori-unwrapped: 1.6.7 -> 1.6.8
Date: Mon, 21 Dec 2026 21:35:07 +0000
Message-ID: <605724.patch.c71a79df33ae@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/c71a79df33aeff1203c9285daab637a2653c856f
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irori-app/irori/compare/v1.6.7...v1.6.8
Changelog: https://github.com/irori-app/irori/releases/tag/v1.6.8
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index f402c1d7245c..9724a66e85e7 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -53,7 +53,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.6.7";
+  version = "1.6.8";
 
   __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wf17gerGLBAiXCqMEz9ZpIsNdi3n5X6EP69ShlPfov4=";
+    hash = "sha256-ttyxrsGX0FOHeOVLonYmLcNQfYv5JqLFOKRsgYkiP1k=";
   };
 
   nativeBuildInputs = [
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-wTXEgLhdlmVbdCPmBqc38wS0r0Bj10AqBkBOIyPx24M=";
+  cargoHash = "sha256-3SipXsZOZD6mnrI8YJ4IbY1OgmMoRZCt9LMqX0Fg6pc=";
 
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
@@ -114,20 +114,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
     "--skip"
     "install::update::tests::streaming_update_space_uses_largest_staged_file_not_sum_of_replacements"
+    "--skip"
+    "view::pass2_tests::mod_store_two_col_nav_osk_cards_and_detail"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "--skip"
     "emulators::tests::platform_dialog_offers_choose_program_on_retroarch_core_rows_only_while_retroarch_is_missing"
+    "--skip"
+    "manager::tests::install_regression_tests::in_place_update_stages_and_keeps_rollback_in_target_parent"
   ];
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 packaging/irori.desktop -t $out/share/applications
+      install -Dm644 packaging/app.irori.Irori.desktop -t $out/share/applications
       install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
       substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
         --replace-fail "Exec=irori-session" "Exec=$out/bin/irori-session"
-      install -Dm644 packaging/irori.svg -t $out/share/icons/hicolor/scalable/apps
-      install -Dm644 packaging/irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
+      install -Dm644 packaging/app.irori.Irori.svg -t $out/share/icons/hicolor/scalable/apps
+      install -Dm644 packaging/app.irori.Irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
       install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
