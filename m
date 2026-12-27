From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyprlock: clean up packaging
Date: Sun, 27 Dec 2026 19:36:41 +0000
Message-ID: <608186.patch.b674dcdf83df@nixpkgs.nixlore.dev>
In-Reply-To: <608186@nixpkgs.nixlore.dev>
References: <608186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608186/commits/b674dcdf83dfecfa6c7d9bcc33b51bb2f61103b7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/hy/hyprlock/package.nix | 32 +++++++++++-----------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index afacde5d6297..20fcae5ab56d 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -3,20 +3,19 @@
   gcc16Stdenv,
   fetchFromGitHub,
   cmake,
-  pkg-config,
-  libxkbcommon,
   hyprgraphics,
   hyprlang,
   hyprwayland-scanner,
+  libdrm,
+  libgbm,
+  libxkbcommon,
+  nix-update-script,
   pam,
+  pkg-config,
   sdbus-cpp_2,
-  systemdLibs,
   wayland,
   wayland-protocols,
   wayland-scanner,
-  libdrm,
-  libgbm,
-  nix-update-script,
 }:
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
@@ -32,8 +31,8 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    pkg-config
     hyprwayland-scanner
+    pkg-config
     wayland-scanner
   ];
 
@@ -41,26 +40,23 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     hyprgraphics
     hyprlang
     libdrm
-    libxkbcommon
     libgbm
+    libxkbcommon
     pam
     sdbus-cpp_2
-    systemdLibs
     wayland
     wayland-protocols
   ];
 
-  # Install hyprlock config in location upstream looks
-  # https://github.com/hyprwm/hyprlock/blob/c976b6a1d135d3743556dc225c80e24918ef1fd5/src/config/ConfigManager.cpp#L185-L191
-  # https://github.com/hyprwm/hyprutils/blob/6a8bc9d2a4451df12f5179dc0b1d2d46518a90ab/src/path/Path.cpp#L71-L72
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
+  # Hyprlock looks for its config in XDG_CONFIG_DIRS.
   postInstall = ''
     mkdir -p $out/etc/xdg/hypr
-    ln -s $out/share/hypr/hyprlock.conf $out/etc/xdg/hypr/hyprlock.conf
+    ln -s $out/share/hypr/hyprlock.conf $out/etc/xdg/hypr/
   '';
 
-  cmakeBuildType = "RelWithDebInfo";
-  separateDebugInfo = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -68,9 +64,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hyprwm/hyprlock";
     changelog = "https://github.com/hyprwm/hyprlock/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      iynaix
-    ];
+    maintainers = with lib.maintainers; [ iynaix ];
     teams = [ lib.teams.hyprland ];
     mainProgram = "hyprlock";
     platforms = lib.platforms.linux;
