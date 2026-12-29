From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irori-unwrapped: 1.6.8 -> 1.7.1
Date: Tue, 29 Dec 2026 15:09:30 +0000
Message-ID: <608965.patch.46d3b781c9fe@nixpkgs.nixlore.dev>
In-Reply-To: <608965@nixpkgs.nixlore.dev>
References: <608965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608965/commits/46d3b781c9fe859dda8e4652e1f539f52107d68c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229150930.OtgRlD25Nk0ZdewEYrKAKRBIFk9zfhvjDXjjFW1vgic@z>

Diff: https://github.com/irori-app/irori/compare/v1.6.8...v1.7.1
Changelog: https://github.com/irori-app/irori/releases/tag/v1.7.1

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 35 ++++++++++++++-------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 9724a66e85e7..f5090c8c8c71 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -29,6 +29,7 @@
   pciutils,
   perl,
   pkg-config,
+  pkgsCross,
   procps,
   pulseaudio,
   python3,
@@ -53,7 +54,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.6.8";
+  version = "1.7.1";
 
   __structuredAttrs = true;
 
@@ -61,7 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ttyxrsGX0FOHeOVLonYmLcNQfYv5JqLFOKRsgYkiP1k=";
+    hash = "sha256-g/p1DrChQ1dKmcrDSH9Je2NDckxqCQXGWNkQ++yZ5SQ=";
   };
 
   nativeBuildInputs = [
@@ -89,7 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-3SipXsZOZD6mnrI8YJ4IbY1OgmMoRZCt9LMqX0Fg6pc=";
+  cargoHash = "sha256-3mSu5YJiBxcdJpcBQm4szh0mRF8OJg63x24tpf4MkcE=";
 
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
@@ -114,16 +115,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
     "--skip"
     "install::update::tests::streaming_update_space_uses_largest_staged_file_not_sum_of_replacements"
-    "--skip"
-    "view::pass2_tests::mod_store_two_col_nav_osk_cards_and_detail"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    "--skip"
-    "emulators::tests::platform_dialog_offers_choose_program_on_retroarch_core_rows_only_while_retroarch_is_missing"
-    "--skip"
-    "manager::tests::install_regression_tests::in_place_update_stages_and_keeps_rollback_in_target_parent"
   ];
 
+  # tests can't find irori-ext-host in cargo 1.100's target layout
+  preCheck = ''
+    export CARGO_TARGET_DIR=$PWD/target/${stdenv.hostPlatform.rust.cargoShortTarget}
+  '';
+
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       install -Dm644 packaging/app.irori.Irori.desktop -t $out/share/applications
@@ -133,6 +131,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install -Dm644 packaging/app.irori.Irori.svg -t $out/share/icons/hicolor/scalable/apps
       install -Dm644 packaging/app.irori.Irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
       install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
+      install -Dm644 ${lib.getExe finalAttrs.passthru.gamelogin} -t $out/libexec/irori
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       app=$out/Applications/Irori.app
@@ -205,6 +204,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     "--package=irori"
+    "--package=irori-ext-host"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "--package=irori-session" ]
   ++ lib.optionals withWebLogin [ "--package=irori-sign-in" ];
@@ -216,6 +216,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontWrapGApps = true;
 
   passthru = {
+    gamelogin = pkgsCross.mingw-ucrt-x86_64-llvm.rustPlatform.buildRustPackage {
+      inherit (finalAttrs) version src cargoDeps;
+      __structuredAttrs = true;
+      buildAndTestSubdir = "crates/bnet-gamelogin";
+      # avoid needing libunwind.dll
+      env.CARGO_TARGET_X86_64_PC_WINDOWS_GNULLVM_RUSTFLAGS = "-C target-feature=+crt-static";
+      pname = "irori-bnet-gamelogin";
+      meta = finalAttrs.meta // {
+        description = "Windows helper that hands a Battle.net login to a game";
+        mainProgram = "irori-bnet-gamelogin.exe";
+        platforms = lib.platforms.windows;
+      };
+    };
     providedSessions = [ "irori-session" ];
     updateScript = nix-update-script { };
   };
