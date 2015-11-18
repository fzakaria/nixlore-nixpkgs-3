From: "Jonas D" <Jomik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add focus_password if defaultUser is set
Date: Wed, 18 Nov 2015 22:37:10 +0000
Message-ID: <11135.patch.5fe18596be87@nixpkgs.nixlore.dev>
In-Reply-To: <11135@nixpkgs.nixlore.dev>
References: <11135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11135/commits/5fe18596be8725c8fdc7b0cfef3b6e01ccb711f2
X-GitHub-Login: Jomik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add "focus_password yes" if defaultUser is set, to match the description of defaultUser.
---
 nixos/modules/services/x11/display-managers/slim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index 545f4283828a..210b4d6e152c 100644
--- a/nixos/modules/services/x11/display-managers/slim.nix
+++ b/nixos/modules/services/x11/display-managers/slim.nix
@@ -18,6 +18,7 @@ let
       halt_cmd ${config.systemd.package}/sbin/shutdown -h now
       reboot_cmd ${config.systemd.package}/sbin/shutdown -r now
       ${optionalString (cfg.defaultUser != null) ("default_user " + cfg.defaultUser)}
+      ${optionalString (cfg.defaultUser != null) ("focus_password yes")}
       ${optionalString cfg.autoLogin "auto_login yes"}
       ${cfg.extraConfig}
     '';
