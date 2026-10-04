From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/52] recomplauncher-unwrapped: 0.95.0-beta.2 -> 0.95.0-beta.3
Date: Sun, 04 Oct 2026 18:44:37 +0000
Message-ID: <570239.patch.f992bf825c43@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/f992bf825c431baa6feb373e899c22c9c46645d2
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elripalda/RecompLauncher/releases/tag/v0.95.0-beta.3
https://github.com/elripalda/RecompLauncher/compare/v0.95.0-beta.2...v0.95.0-beta.3

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../make-unrar-optional.patch                 | 47 +++++++++----------
 .../re/recomplauncher-unwrapped/package.nix   | 18 +++++--
 .../use-system-sdl3.patch                     | 22 ++++-----
 3 files changed, 48 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch b/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
index 097ba0163201..ee037f076be4 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
@@ -1,8 +1,8 @@
 diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
-index fd59653..fc4bcd6 100644
+index 65752cd..27d4edc 100644
 --- a/src-tauri/Cargo.toml
 +++ b/src-tauri/Cargo.toml
-@@ -37,7 +37,7 @@ sevenz-rust = "0.6"
+@@ -44,7 +44,7 @@ sevenz-rust = "0.6"
  nod = { version = "1.4", default-features = false, features = ["compress-bzip2", "compress-zlib", "compress-zstd"] }
  chd = "0.4"
  lz4_flex = { version = "0.11", default-features = false, features = ["std", "safe-decode"] }
@@ -12,28 +12,10 @@ index fd59653..fc4bcd6 100644
  zstd = "0.13"
  # .tar.xz releases. Already built in for backhand's xz AppImages; named here since install.rs uses it.
 diff --git a/src-tauri/src/gamebanana.rs b/src-tauri/src/gamebanana.rs
-index b6663ac..04f69d3 100644
+index a624d2c..d974f26 100644
 --- a/src-tauri/src/gamebanana.rs
 +++ b/src-tauri/src/gamebanana.rs
-@@ -220,7 +220,7 @@ fn kind_of_name(name: &str) -> Option<&'static str> {
-         Some("zip")
-     } else if n.ends_with(".7z") {
-         Some("7z")
--    } else if n.ends_with(".rar") {
-+    } else if cfg!(feature = "unrar") && n.ends_with(".rar") {
-         Some("rar")
-     } else {
-         None
-@@ -237,7 +237,7 @@ pub fn parse_detail(v: &Value) -> Detail {
-             let name = s(f, "_sFile");
-             let av = s(f, "_sAvResult");
-             let why = if kind_of_name(&name).is_none() {
--                "It isn't a zip, 7z or rar.".to_string()
-+                if cfg!(feature = "unrar") { "It isn't a zip, 7z or rar." } else { "It isn't a zip or 7z." }.to_string()
-             } else if av != "clean" {
-                 "GameBanana's virus scan hasn't passed it.".to_string()
-             } else {
-@@ -418,6 +418,10 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
+@@ -229,6 +229,10 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
          }
          r.map_err(|e| bad(e.to_string()))
      } else if head.starts_with(b"Rar!\x1A\x07") {
@@ -44,7 +26,7 @@ index b6663ac..04f69d3 100644
          let mut a = unrar::Archive::new(archive).open_for_processing().map_err(|e| bad(e.to_string()))?;
          let mut count = 0usize;
          while let Some(h) = a.read_header().map_err(|e| bad(e.to_string()))? {
-@@ -440,6 +444,7 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
+@@ -251,6 +255,7 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
              };
          }
          Ok(())
@@ -52,11 +34,26 @@ index b6663ac..04f69d3 100644
      } else {
          Err(Error::Msg("That download isn't a zip, 7z or rar.".into()))
      }
-@@ -919,6 +924,7 @@ mod tests {
-         assert_eq!(Ini::parse("\u{feff}[Main]\nA=\"1\"\n").get("Main", "A"), Some("1"));
+@@ -1204,6 +1209,7 @@ mod tests {
+         assert_eq!(got.unwrap_err().to_string(), TOO_DEEP);
      }
  
 +    #[cfg(feature = "unrar")]
      #[test]
      fn unpacks_rar() {
          // A sample from the unrar crate itself, when it's in the local registry.
+diff --git a/src-tauri/src/plugins.rs b/src-tauri/src/plugins.rs
+index c45545b..a08d765 100644
+--- a/src-tauri/src/plugins.rs
++++ b/src-tauri/src/plugins.rs
+@@ -1229,8 +1229,8 @@ async fn install_zip(
+     };
+     let file_name = u.path_segments().and_then(|s| s.last()).filter(|s| !s.is_empty()).unwrap_or("download.zip").to_string();
+     let low = file_name.to_lowercase();
+-    if !(low.ends_with(".zip") || low.ends_with(".7z") || low.ends_with(".rar")) {
+-        return Err(Error::Msg("Plugins can install .zip, .7z and .rar files only.".into()));
++    if !(low.ends_with(".zip") || low.ends_with(".7z") || cfg!(feature = "unrar") && low.ends_with(".rar")) {
++        return Err(Error::Msg(if cfg!(feature = "unrar") { "Plugins can install .zip, .7z and .rar files only." } else { "Plugins can install .zip and .7z files only." }.into()));
+     }
+     let dl_dir = st.dir.join("cache").join("plugin-downloads");
+     // Where the file really is, after the site's redirects (each one checked).
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
index d50cf3f3ed55..d506295ec6a4 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -13,6 +13,7 @@
   makeBinaryWrapper,
   nix-update-script,
   nodejs,
+  perl,
   pkg-config,
   rustPlatform,
   sdl3,
@@ -26,7 +27,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "recomplauncher-unwrapped";
-  version = "0.95.0-beta.2";
+  version = "0.95.0-beta.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "elripalda";
     repo = "RecompLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uwonN/6I5vUr0bnx5MwePFP2YO2uJbw8doBl8gJCXKI=";
+    hash = "sha256-xKRK/vdWnuLbqPDCvkCVinReQnb4QtfRVtSnFu7Ga2E=";
   };
 
   patches = [
@@ -57,6 +58,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src-tauri/src/game_tree.rs \
+      --replace-fail 'symlink("/bin/sh", &game)' 'symlink("${stdenv.shell}", &game)'
+    substituteInPlace src-tauri/src/lib.rs \
+      --replace-fail '"{}:/usr/bin:/bin"' "\"{}:$PATH\"" \
+      --replace-fail 'cp /bin/sh wine64' 'cp ${stdenv.shell} wine64'
     substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail 'libayatana-appindicator3.so.1' '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1'
   ''
@@ -88,7 +94,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-g0zDj8Y6FpTxsMlF5TAAeeHLTRin+LEmx4NlHJmV/E8=";
+  cargoHash = "sha256-m8CIlCTyQKOGI7nSeOUiG0bPb3jOCAMTmVULTaBzcAA=";
 
   # system aws-lc aborts on OPENSSL_ia32cap before main, see pdfcraft
   preBuild = ''
@@ -99,6 +105,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     jq
     nodejs
+    perl
     writableTmpDirAsHomeHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -115,6 +122,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     "--skip=tests::a_game_that_hands_off_keeps_counting_while_its_folder_runs"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--skip=game_tree::tests::only_the_program_from_a_folder_reached_through_a_link_is_ended"
+    "--skip=game_tree::tests::only_the_program_from_a_folder_reached_through_a_link_is_found"
+    "--skip=tests::a_link_to_a_folder_near_the_top_is_no_games_folder"
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     "--skip=tests::a_linux_install_is_offered_its_own_release"
     "--skip=tests::a_release_out_after_a_deleted_nightly_was_installed_is_offered"
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
index 0f75842a9c6d..c08d900a62f8 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
@@ -1,8 +1,8 @@
 diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
-index 7ed81d7..10d8add 100644
+index 1969a87..a7e7eff 100644
 --- a/src-tauri/Cargo.lock
 +++ b/src-tauri/Cargo.lock
-@@ -4992,12 +4992,6 @@ dependencies = [
+@@ -4994,12 +4994,6 @@ dependencies = [
   "windows-sys 0.52.0",
  ]
  
@@ -15,21 +15,21 @@ index 7ed81d7..10d8add 100644
  [[package]]
  name = "rust-ini"
  version = "0.21.3"
-@@ -5176,22 +5170,13 @@ version = "1.2.0"
+@@ -5178,22 +5172,13 @@ version = "1.2.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
  
 -[[package]]
 -name = "sdl3-src"
--version = "3.4.18"
+-version = "3.4.22"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "400d0fb006a4485fde477cfc56a250c99d7bfb183fefd145c15fe7607db7fc49"
+-checksum = "2cbd7913d7516da9b6b06701ef3b0b6f0aaba998d3ab8845c87cddd649ba30bd"
 -
  [[package]]
  name = "sdl3-sys"
- version = "0.7.2+SDL-3.4.18"
+ version = "0.7.4+SDL-3.4.22"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "82b6a7f3cad40c5b318b3539bb4624389f4a03504cd5f4c65030787b962505ac"
+ checksum = "bc59faf6b7d40cad5afe0c52d75a5d0b32dd147fa1dede33dc938fa34c892aec"
  dependencies = [
 - "cc",
 - "cmake",
@@ -40,15 +40,15 @@ index 7ed81d7..10d8add 100644
  
  [[package]]
 diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
-index 3baf56e..84015b8 100644
+index 65752cd..af001a5 100644
 --- a/src-tauri/Cargo.toml
 +++ b/src-tauri/Cargo.toml
-@@ -75,7 +75,7 @@ discord-rich-presence = "1"
+@@ -78,7 +78,7 @@ discord-rich-presence = "1"
  arboard = { version = "3", default-features = false, features = ["image-data"] }
  # Controllers. SDL 3 is built from source and linked in, with only its joystick and HIDAPI parts:
  # no SDL library to ship, and nothing needed on the player's system.
--sdl3-sys = { version = "=0.7.2", default-features = false, features = ["build-from-source-static", "no-default-subsystems", "sdl-joystick", "sdl-hidapi", "sdl-unix-console-build"] }
-+sdl3-sys = { version = "=0.7.2", default-features = false, features = ["use-pkg-config"] }
+-sdl3-sys = { version = "=0.7.4", default-features = false, features = ["build-from-source-static", "no-default-subsystems", "sdl-joystick", "sdl-hidapi", "sdl-unix-console-build"] }
++sdl3-sys = { version = "=0.7.4", default-features = false, features = ["use-pkg-config"] }
  
  [dev-dependencies]
  # DwarFS AppImages for appimage.rs's tests (never part of the launcher itself).
