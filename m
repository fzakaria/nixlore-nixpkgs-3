From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: include option for iwd backend
Date: Tue, 23 Oct 2018 01:52:13 +0000
Message-ID: <48851.patch.0e49fa94a30b@nixpkgs.nixlore.dev>
In-Reply-To: <48851@nixpkgs.nixlore.dev>
References: <48851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48851/commits/0e49fa94a30bb351e98a5a067f7c4626941f1127
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/networkmanager.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 2d76e0676b24..04a07ce1f88b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -34,6 +34,8 @@ let
 
     [device]
     wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
+    ${optionalString (cfg.backend == "iwd")
+      ''wifi.backend=iwd''}
 
     ${cfg.extraConfig}
   '';
@@ -189,6 +191,14 @@ in {
         '';
       };
 
+      backend = mkOption {
+        type = types.enum [ "wpa_supplicant" "iwd" ];
+        default = "wpa_supplicant";
+        description = ''
+          Sets the tool used for the wifi backend.
+        '';
+      };
+
       ethernet.macAddress = macAddressOpt;
 
       wifi = {
@@ -502,9 +512,11 @@ in {
 
     # Turn off NixOS' network management
     networking = {
-      useDHCP = false;
+      useDHCP = cfg.backend == "iwd";
       # use mkDefault to trigger the assertion about the conflict above
       wireless.enable = lib.mkDefault false;
+
+      wireless.iwd.enable = cfg.backend == "iwd";
     };
 
     security.polkit.extraConfig = polkitConf;
