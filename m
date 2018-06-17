From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networkmanager: add extraConfig
Date: Sun, 17 Jun 2018 17:04:22 +0000
Message-ID: <42132.patch.bb2c507a6bfc@nixpkgs.nixlore.dev>
In-Reply-To: <42132@nixpkgs.nixlore.dev>
References: <42132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42132/commits/bb2c507a6bfce430c909773eeb19476a7aaf5e26
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index f4c4adcaaeb8..fe18ab3f3876 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -38,6 +38,8 @@ let
 
     [device]
     wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
+    
+    ${cfg.extraConfig}
   '';
 
   /*
@@ -119,6 +121,14 @@ in {
           to change network settings to this group.
         '';
       };
+      
+      extraConfig = mkOption {
+        type = types.lines;
+        default = '''';
+        description = ''
+          Configuration appended to the generated NetworkManager.conf. 
+        '';
+      };
 
       unmanaged = mkOption {
         type = types.listOf types.string;
