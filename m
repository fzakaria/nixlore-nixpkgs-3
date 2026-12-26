From: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridtracker2: 2.261019.5 -> 2.261224.1
Date: Sat, 26 Dec 2026 07:35:23 +0000
Message-ID: <607545.patch.97527dc1d454@nixpkgs.nixlore.dev>
In-Reply-To: <607545@nixpkgs.nixlore.dev>
References: <607545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607545/commits/97527dc1d454dc0738fb192d35372af165e73a8b
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the new serialport binding from source and copy the Electron
resources recursively to keep app.asar.unpacked. Provide udevadm for
port enumeration on Linux and install the upstream Stream Deck rule.
---
 pkgs/by-name/gr/gridtracker2/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/gridtracker2/package.nix b/pkgs/by-name/gr/gridtracker2/package.nix
index f0c674617d7a..5ae5c9ede4bb 100644
--- a/pkgs/by-name/gr/gridtracker2/package.nix
+++ b/pkgs/by-name/gr/gridtracker2/package.nix
@@ -8,26 +8,30 @@
   makeBinaryWrapper,
   makeDesktopItem,
   nix-update-script,
+  systemdMinimal,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "gridtracker2";
-  version = "2.261019.5";
+  version = "2.261224.1";
 
   src = fetchFromGitLab {
     owner = "gridtracker.org";
     repo = "gridtracker2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u6Yg1ZKSIsotOZg4n1dZM4X1hyY9J3PVJEm29S4ykYo=";
+    hash = "sha256-d/EgllmR4aZtgz7DbW18h7GOl1UbIx7p1I/AEQ5wgf0=";
   };
 
-  npmDepsHash = "sha256-N9ldnxV+mW8AfpF84iNXqrTRH0VwR2til+M2CkYhXZg=";
+  npmDepsHash = "sha256-WTLF5DPIUtO1MupbA2ZHoC2ZcE99AyQNqSVshfMz/XA=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
     copyDesktopItems
   ];
 
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+    npm_config_build_from_source = "true";
+  };
 
   makeCacheWritable = true;
 
@@ -51,6 +55,9 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # Only ship the locally built serialport binding.
+    rm -r node_modules/@serialport/bindings-cpp/prebuilds
+
     # the electronDist directory needs to be outside of the working directory
     # otherwise the electron-builder config accidentally includes it inside the .asar file
     electron_dist="$(mktemp -d)"
@@ -72,14 +79,14 @@ buildNpmPackage (finalAttrs: {
 
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dvm644 -t "$out/share/gridtracker2/resources" \
-     ./dist/linux*/resources/*
-    install -Dvm644 -t "$out/share/gridtracker2/locales" \
-      ./dist/linux*/locales/*
+    mkdir -p "$out/share/gridtracker2"
+    cp -r dist/linux*/{locales,resources} "$out/share/gridtracker2/"
     install -Dvm644 ./resources/icon.png \
       "$out/share/icons/hicolor/256x256/apps/gridtracker2.png"
+    install -Dm644 build/linux/60-gridtracker2-streamdeck.rules -t "$out/lib/udev/rules.d"
 
     makeWrapper ${lib.getExe electron} $out/bin/gridtracker2 \
+      --suffix PATH : ${lib.makeBinPath [ systemdMinimal ]} \
       --add-flags $out/share/gridtracker2/resources/app.asar \
       --add-flags "--no-sandbox --disable-gpu-sandbox" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
