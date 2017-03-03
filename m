From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] networkmanager service: change the default MAC-address to "preserve"
Date: Fri, 03 Mar 2017 21:59:03 +0000
Message-ID: <23464.patch.d7f3af692bce@nixpkgs.nixlore.dev>
In-Reply-To: <23464@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464/commits/d7f3af692bce7618ec51e075e6d5d851c15054c6
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/networkmanager.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 23a04b8db794..4fd052314140 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -24,10 +24,8 @@ let
 
     [connection]
     ipv6.ip6-privacy=2
-    ${optionalString (cfg.ethernet.macAddress != null)
-      ''ethernet.cloned-mac-address=${cfg.ethernet.macAddress}''}
-    ${optionalString (cfg.wifi.macAddress != null)
-      ''wifi.cloned-mac-address=${cfg.wifi.macAddress}''}
+    ethernet.cloned-mac-address=${cfg.ethernet.macAddress}
+    wifi.cloned-mac-address=${cfg.wifi.macAddress}
   '';
 
   /*
@@ -145,8 +143,8 @@ in {
       };
 
       ethernet.macAddress = mkOption {
-        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));
-        default = null;
+        type = types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]);
+        default = "preserve";
         example = "00:11:22:33:44:55";
         description = ''
           "XX:XX:XX:XX:XX:XX": MAC address of the interface.
@@ -159,8 +157,8 @@ in {
       };
 
       wifi.macAddress = mkOption {
-        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));
-        default = null;
+        type = types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]);
+        default = "preserve";
         example = "random";
         description = ''
           "XX:XX:XX:XX:XX:XX": MAC address of the interface.
