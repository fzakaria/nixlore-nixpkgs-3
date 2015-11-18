From: "Jonas D" <Jomik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add focus_password if defaultUser is set
Date: Wed, 18 Nov 2015 22:49:48 +0000
Message-ID: <11136.patch.5ffbc9755acf@nixpkgs.nixlore.dev>
In-Reply-To: <11136@nixpkgs.nixlore.dev>
References: <11136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11136/commits/5ffbc9755acfd22aef2b55ae06f43a63c4142098
X-GitHub-Login: Jomik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 'focus_password yes' if defaultUser is set, to reflect the description of defaultUser.
---
 nixos/modules/services/x11/display-managers/slim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index 53aa682bca36..e3db0230d3b7 100644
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
