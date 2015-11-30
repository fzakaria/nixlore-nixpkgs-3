From: "Timo Meijer" <timo.meijer@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-gtk-greeter module: Fix error when lightdm disabled
Date: Mon, 30 Nov 2015 19:07:40 +0000
Message-ID: <11364.patch.947dcc811b88@nixpkgs.nixlore.dev>
In-Reply-To: <11364@nixpkgs.nixlore.dev>
References: <11364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11364/commits/947dcc811b880c1b787c670b66c3d3e43073e9bd
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/lightdm-greeters/gtk.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index bea443aa9c42..ebcceabc785b 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -108,7 +108,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (ldmcfg.enable && cfg.enable) {
 
     services.xserver.displayManager.lightdm.greeter = mkDefault {
       package = wrappedGtkGreeter;
