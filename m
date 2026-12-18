From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] binance: fix startup on Wayland
Date: Fri, 18 Dec 2026 16:32:05 +0000
Message-ID: <604289.patch.a47aa6c4b522@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289/commits/a47aa6c4b52289a83ef33e30d1f607f11243adca
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binance disables hardware acceleration by default, which prevents
hidden Electron windows from emitting ready-to-show on native Wayland.

Stop injecting Wayland flags through NIXOS_OZONE_WL. Users can still
opt into native Wayland via commandLineArgs.

See https://github.com/electron/electron/issues/48859
---
 pkgs/by-name/bi/binance/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
index dd209bfc65d2..bd0d8418e3c6 100644
--- a/pkgs/by-name/bi/binance/package.nix
+++ b/pkgs/by-name/bi/binance/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace "$out/share/applications/binance.desktop" \
       --replace-fail "/opt/Binance/binance" "$out/bin/binance"
 
+    # Do not pass NIXOS_OZONE_WL Wayland flags by default: Binance disables
+    # hardware acceleration by default, and on native Wayland with GPU
+    # compositing disabled Electron hidden windows fail to emit
+    # ready-to-show (https://github.com/electron/electron/issues/48859).
+    # Users who enable hardware acceleration can opt in via commandLineArgs.
     makeWrapper "${lib.getExe electron}" "$out/bin/binance" \
       --add-flags "$out/share/binance/app.asar" \
       --suffix PATH : "${
@@ -62,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
           xdg-utils
         ]
       }" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs} \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1
 
