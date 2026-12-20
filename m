From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamemode: modernize
Date: Sun, 20 Dec 2026 15:21:59 +0000
Message-ID: <605087.patch.7719b7cce5bd@nixpkgs.nixlore.dev>
In-Reply-To: <605087@nixpkgs.nixlore.dev>
References: <605087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605087/commits/7719b7cce5bdba4bbf8b87bad545e62c2afdb33c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamemode/package.nix | 37 ++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
index f984aa2b0c96..3d2f480810db 100644
--- a/pkgs/by-name/ga/gamemode/package.nix
+++ b/pkgs/by-name/ga/gamemode/package.nix
@@ -3,17 +3,20 @@
   stdenv,
   fetchFromGitHub,
   pkgsi686Linux,
-  makeWrapper,
+  makeBinaryWrapper,
   meson,
   ninja,
   pkg-config,
+  bashNonInteractive,
   dbus,
   inih,
   systemdLibs,
   appstream,
+  versionCheckHook,
   findutils,
   gawk,
   procps,
+  testers,
   nix-update-script,
 }:
 
@@ -21,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gamemode";
   version = "1.8.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "FeralInteractive";
     repo = "gamemode";
@@ -56,22 +62,23 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     meson
     ninja
     pkg-config
   ];
 
   buildInputs = [
+    bashNonInteractive
     dbus
     inih
     systemdLibs
   ];
 
   mesonFlags = [
-    "-Dwith-pam-limits-dir=etc/security/limits.d"
-    "-Dwith-systemd-user-unit-dir=lib/systemd/user"
-    "-Dwith-systemd-group-dir=lib/sysusers.d"
+    (lib.mesonOption "with-pam-limits-dir" "etc/security/limits.d")
+    (lib.mesonOption "with-systemd-user-unit-dir" "lib/systemd/user")
+    (lib.mesonOption "with-systemd-group-dir" "lib/sysusers.d")
 
     # The meson builder installs internal executables to $lib/lib by
     # default, but they should be installed to "$out". It's also more
@@ -84,11 +91,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     appstream
   ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/gamemoded";
 
+  # Add $lib/lib to the rpath of everything below since
+  # they use dlopen to load libgamemode. Can't use makeWrapper since
+  # it would break the security wrapper in the NixOS module.
   postFixup = ''
-    # Add $lib/lib to the rpath of everything below since
-    # they use dlopen to load libgamemode. Can't use makeWrapper since
-    # it would break the security wrapper in the NixOS module.
     for bin in "$out/bin/gamemoded" "$out/bin/gamemode-simulate-game" "$lib/lib/libgamemodeauto.so"; do
       patchelf --set-rpath "$lib/lib:$(patchelf --print-rpath "$bin")" "$bin"
     done
@@ -103,15 +113,22 @@ stdenv.mkDerivation (finalAttrs: {
       }
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Optimise Linux system performance on demand";
     homepage = "https://feralinteractive.github.io/gamemode";
-    changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kira-bruneau ];
     platforms = lib.platforms.linux;
     mainProgram = "gamemoderun"; # Requires NixOS module to run
+    pkgConfigModules = [
+      "gamemode"
+      "libgamemodeauto"
+    ];
   };
 })
