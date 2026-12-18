From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] binance: explicitly use X11 by default
Date: Fri, 18 Dec 2026 16:32:05 +0000
Message-ID: <604289.patch.c7984a9b3718@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289/commits/c7984a9b3718c9f8fafad8e6d573980ab9eb88b1
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron automatically selects Wayland even without explicit Wayland
flags. Binance disables hardware acceleration by default, which can
prevent hidden windows from emitting ready-to-show on native Wayland.

Default to --ozone-platform=x11 to ensure the main window appears.

See https://github.com/electron/electron/issues/48859
---
 pkgs/by-name/bi/binance/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
index dd209bfc65d2..f8e14d87acaa 100644
--- a/pkgs/by-name/bi/binance/package.nix
+++ b/pkgs/by-name/bi/binance/package.nix
@@ -14,7 +14,10 @@
   libsecret,
   procps,
   xdg-utils,
-  commandLineArgs ? "",
+  # Binance disables hardware acceleration by default, which can prevent
+  # hidden Electron windows from emitting ready-to-show on native Wayland.
+  # See https://github.com/electron/electron/issues/48859
+  commandLineArgs ? "--ozone-platform=x11",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
           xdg-utils
         ]
       }" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs} \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1
 
