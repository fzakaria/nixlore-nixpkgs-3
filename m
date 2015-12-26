From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkbDir: fix evaluation bug in xkbDir option
Date: Sat, 26 Dec 2015 01:36:32 +0000
Message-ID: <11951.patch.352ad821652c@nixpkgs.nixlore.dev>
In-Reply-To: <11951@nixpkgs.nixlore.dev>
References: <11951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11951/commits/352ad821652c31b424ddf0f9e9d125232ea32a3d
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @globin
---
 nixos/modules/services/x11/xserver.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 2bcaf2cf2a37..aeda5e25b2e0 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -281,8 +281,8 @@ in
       };
 
       xkbDir = mkOption {
-        type = types.str;
-        default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
+        type = types.nullOr types.str;
+        default = null;
         description = ''
         Path used for -xkbdir xserver parameter.
         '';
@@ -435,8 +435,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-
+  config = let
+      xkbDir = if cfg.xkbDir != null then cfg.xkbDir else "${pkgs.xkeyboard_config}/etc/X11/xkb";
+  in mkIf cfg.enable {
     hardware.opengl.enable = mkDefault true;
 
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
