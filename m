From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] retroarch-bare: 1.22.2 -> 1.22.2-unstable-2026-12-28
Date: Tue, 29 Dec 2026 02:12:55 +0000
Message-ID: <608778.patch.8f93d36697c3@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778/commits/8f93d36697c3b0f87a2778e4e202d0d286894c3c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229021255.Sw8uHQypD8eIq0SSPyfZu0WtHVy5aa3RmxCH_KOXAtM@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 nixos/tests/retroarch-wrapper.nix          |  5 ++--
 pkgs/by-name/re/retroarch-bare/package.nix | 32 +++++++---------------
 2 files changed, 13 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/retroarch-wrapper.nix b/nixos/tests/retroarch-wrapper.nix
index 3d3a35063e67..b3a1368bd732 100644
--- a/nixos/tests/retroarch-wrapper.nix
+++ b/nixos/tests/retroarch-wrapper.nix
@@ -16,7 +16,7 @@ let
       video_vsync = "false";
       pause_nonactive = "false";
       input_close_content = "q";
-      quit_press_twice = "false";
+      confirm_close = "false";
       core_info_cache_enable = "false";
       config_save_on_exit = "true";
     };
@@ -52,7 +52,8 @@ in
     machine.wait_until_succeeds("grep -q 'SET_SUPPORT_NO_GAME: yes' /tmp/retroarch.log")
     # Allow RetroArch's startup input-release gate to clear.
     machine.sleep(duration=timedelta(seconds=1))
-    machine.send_key("q")
+    # RetroArch misses the short key press of send_key
+    machine.send_monitor_command("sendkey q 500")
     machine.wait_until_succeeds(
         "grep -q 'starting dummy core' /tmp/retroarch.log", timeout=timedelta(seconds=30)
     )
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 87a2ea1dbb7a..bb4542b0164c 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -6,20 +6,16 @@
   dbus,
   fetchFromGitHub,
   ffmpeg_7,
-  flac,
   freetype,
   gamemode,
-  gitUpdater,
   libdrm,
   libGL,
-  libGLU,
   libpulseaudio,
   libv4l,
   libx11,
   libxdmcp,
   libxext,
   libxkbcommon,
-  libxml2,
   libxxf86vm,
   makeBinaryWrapper,
   mbedtls,
@@ -31,13 +27,12 @@
   python3,
   qt6,
   SDL2,
-  spirv-tools,
   udev,
+  unstableGitUpdater,
   vulkan-loader,
   wayland,
   wayland-scanner,
   wrapGAppsHook3,
-  zlib,
   # wrapper deps
   libretro,
   libretro-core-info,
@@ -59,13 +54,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "retroarch-bare";
-  version = "1.22.2";
+  version = "1.22.2-unstable-2026-12-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "RetroArch";
-    hash = "sha256-+3jgoh6OVbPzW5/nCvpB1CRgkMTBxLkYMm6UV16/cfU=";
-    rev = "v${finalAttrs.version}";
+    hash = "sha256-z3TQMLK0q+SAMMSV5nrFlf1yv8INOoq6+LINoksNpwk=";
+    rev = "a72a6593f26797a26a8e8c157d4a72d845364719";
   };
 
   nativeBuildInputs = [
@@ -78,17 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ffmpeg_7
-    flac
     freetype
     libGL
-    libGLU
-    libxml2
     mbedtls
     python3
     qt6.qtbase
     SDL2
-    spirv-tools
-    zlib
   ]
   ++ lib.optional enableNvidiaCgToolkit nvidia_cg_toolkit
   ++ lib.optional withVulkan vulkan-loader
@@ -116,11 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--disable-update_cores"
-    "--disable-builtinmbedtls"
-    "--enable-systemmbedtls"
-    "--disable-builtinzlib"
-    # https://github.com/libretro/RetroArch/issues/18370
-    # "--disable-builtinflac"
+    "--enable-mbedtls"
     "--disable-update_assets"
     "--disable-update_core_info"
   ]
@@ -154,8 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (nixosTests) retroarch;
       wrapper = nixosTests.retroarch-wrapper;
     };
-    updateScript = gitUpdater {
-      rev-prefix = "v";
+    updateScript = unstableGitUpdater {
+      # The last release is too many commits ago for a shallow clone
+      shallowClone = false;
+      tagPrefix = "v";
     };
     wrapper =
       {
@@ -186,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-platform emulator frontend for libretro cores";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    changelog = "https://github.com/libretro/RetroArch/blob/v${finalAttrs.version}/CHANGES.md";
+    changelog = "https://github.com/libretro/RetroArch/blob/${finalAttrs.src.rev}/CHANGES.md";
     maintainers = with lib.maintainers; [
       kolbycrouch
     ];
