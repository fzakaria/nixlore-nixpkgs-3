From: "nikita_x44" <nikita@okic.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: restart the service whenever its config is updated
Date: Fri, 01 Jan 2027 15:35:58 +0000
Message-ID: <610190.patch.e6ef1baa41dd@nixpkgs.nixlore.dev>
In-Reply-To: <610190@nixpkgs.nixlore.dev>
References: <610190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610190/commits/e6ef1baa41dd132326525a01031f5f1204eabfbe
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/upower.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 8853ea9c1a83..7149559e7b76 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -246,6 +246,7 @@ in
     services.udev.packages = [ cfg.package ];
 
     systemd.packages = [ cfg.package ];
+    systemd.services.upower.restartTriggers = [ config.environment.etc."UPower/UPower.conf".source ];
 
     environment.etc."UPower/UPower.conf".text = lib.generators.toINI { } {
       UPower = {
