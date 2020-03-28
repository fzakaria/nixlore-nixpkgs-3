From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.xfce: use 'XFCE' as the session name
Date: Sat, 28 Mar 2020 12:40:44 +0000
Message-ID: <83589.patch.689902a3566d@nixpkgs.nixlore.dev>
In-Reply-To: <83589@nixpkgs.nixlore.dev>
References: <83589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83589/commits/689902a3566d8858ca2dc4dc61d407c07e2a0fec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop session name is used for the 'DesktopNames' field in the
generated session file (xfce.desktop). The standard desktop name for
Xfce is 'XFCE' (all in caps). The value for the 'XDG_CURRENT_DESKTOP'
environment variable is obtained from this field. When this variable
does not have the right value, some features do not work
correctly. For instance, menu items set to show only on Xfce are not
shown.
---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index a08b1947f65b..dc3d2712265f 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -128,7 +128,7 @@ in
     ];
 
     services.xserver.desktopManager.session = [{
-      name = "xfce";
+      name = "XFCE";
       bgSupport = true;
       start = ''
         ${pkgs.runtimeShell} ${pkgs.xfce.xfce4-session.xinitrc} &
