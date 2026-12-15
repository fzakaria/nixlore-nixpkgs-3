From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] irori-unwrapped: enable on darwin
Date: Tue, 15 Dec 2026 04:54:35 +0000
Message-ID: <602633.patch.6c5897af37c4@nixpkgs.nixlore.dev>
In-Reply-To: <602633@nixpkgs.nixlore.dev>
References: <602633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602633/commits/6c5897af37c422a3dc9530f6862ceb9a18518243
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 112 +++++++++++---------
 1 file changed, 62 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 743fe1c9a763..1e9b7fd21ee0 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -68,18 +68,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
   ]
-  ++ lib.optionals withWebLogin [ wrapGAppsHook3 ];
+  ++ lib.optionals (withWebLogin && stdenv.hostPlatform.isLinux) [ wrapGAppsHook3 ];
 
   buildInputs = [
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
     freetype
     libxcb
     libxkbcommon
-    sqlite
     udev
-    zstd
   ]
-  ++ lib.optionals withWebLogin [
+  ++ lib.optionals (withWebLogin && stdenv.hostPlatform.isLinux) [
     glib-networking
     gtk3
     webkitgtk_4_1
@@ -90,6 +92,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
     CARGO_PROFILE_RELEASE_LTO = "thin";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
     RUSTFLAGS = "-C link-arg=-fuse-ld=lld -C link-arg=-Wl,--icf=safe -C link-arg=-Wl,-z,pack-relative-relocs";
   };
 
@@ -100,6 +104,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Most gpui tests abort in the darwin sandbox: AppKit can't load its appearance there
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   checkFlags = [
     "--skip=allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
     "--skip=sync::tests::syncs_with_another_device_through_a_folder"
@@ -110,7 +117,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=palette::tests::ui::finds_games_by_search_and_follows_the_running_ones"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 packaging/irori.desktop -t $out/share/applications
     install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
     substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
@@ -123,54 +130,59 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  postFixup = ''
-    patchelf --add-rpath ${
-      lib.makeLibraryPath [
-        libGL
-        vulkan-loader
-        wayland
-      ]
-    } $out/bin/irori
-    wrapProgram $out/bin/irori \
-      --prefix PATH : ${
-        lib.makeBinPath (
-          [
-            aria2 # BitTorrent downloads
-            aurelia # Steam installs and Workshop, opt-in
-            bubblewrap # per-game sandbox
-            cabextract # winetricks
-            curl # winetricks
-            desktop-file-utils # shortcuts
-            ffmpeg # videos
-            fuse-overlayfs # mod overlays
-            grim # screenshots
-            innoextract # GOG Windows offline installers
-            libarchive # .rar mods
-            ludusavi # save backups
-            p7zip # winetricks
-            pciutils # system info
-            pulseaudio # volume controls (pactl)
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-            umu-launcher # Proton games
-          ]
-          ++ [
-            unzip # GOG Linux offline installers, winetricks
-            vulkan-tools # system info
-            xdg-utils # opening links, irori:// and nxm:// handlers
-            yt-dlp # trailers
-            zenity # winetricks
-          ]
-        )
-      }
-    wrapProgram $out/bin/irori-session --set-default IRORI_BIN $out/bin/irori
-    ${lib.optionalString withWebLogin "wrapGApp $out/bin/irori-sign-in"}
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          vulkan-loader
+          wayland
+        ]
+      } $out/bin/irori
+    ''
+    + ''
+      wrapProgram $out/bin/irori \
+        --prefix PATH : ${
+          lib.makeBinPath (
+            [
+              aria2 # BitTorrent downloads
+              aurelia # Steam installs and Workshop, opt-in
+              cabextract # winetricks
+              curl # winetricks
+              ffmpeg # videos
+              innoextract # GOG Windows offline installers
+              libarchive # .rar mods
+              ludusavi # save backups
+              p7zip # winetricks
+              unzip # GOG Linux offline installers, winetricks
+              yt-dlp # trailers
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isLinux [
+              bubblewrap # per-game sandbox
+              desktop-file-utils # shortcuts
+              fuse-overlayfs # mod overlays
+              grim # screenshots
+              pciutils # system info
+              pulseaudio # volume controls (pactl)
+              vulkan-tools # system info
+              xdg-utils # opening links, irori:// and nxm:// handlers
+              zenity # winetricks
+            ]
+            ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+              umu-launcher # Proton games
+            ]
+          )
+        }
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/irori-session --set-default IRORI_BIN $out/bin/irori
+      ${lib.optionalString withWebLogin "wrapGApp $out/bin/irori-sign-in"}
+    '';
 
   cargoBuildFlags = [
     "--package=irori"
-    "--package=irori-session"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ "--package=irori-session" ]
   ++ lib.optionals withWebLogin [ "--package=irori-sign-in" ];
 
   cargoTestFlags = [ "--workspace" ] ++ lib.optionals (!withWebLogin) [ "--exclude=irori-sign-in" ];
@@ -197,7 +209,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/irori-app/irori/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "irori";
   };
 })
