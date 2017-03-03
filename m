From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] networkmanager service: support changing the mac-address
Date: Fri, 03 Mar 2017 21:59:01 +0000
Message-ID: <23464.patch.b11b5d621c27@nixpkgs.nixlore.dev>
In-Reply-To: <23464@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464/commits/b11b5d621c27254c525867aeb328650c4005431c
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `networking.networkmanager.wifi.macAddress` or `networking.networkmanager.ethernet.macAddress`
to one of these values to change your macAddress.

* "XX:XX:XX:XX:XX:XX": set the MAC address of the interface.
* "permanent": use the permanent MAC address of the device.
* "preserve": don’t change the MAC address of the device upon activation.
* "random": generate a randomized value upon each connect.
* "stable": generate a stable, hashed MAC address.

See https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/ for more information
---
 .../services/networking/networkmanager.nix    | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index c11d4434c206..61b41db72279 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -24,6 +24,10 @@ let
 
     [connection]
     ipv6.ip6-privacy=2
+    ${optionalString (cfg.ethernet.macAddress != null)
+      ''ethernet.cloned-mac-address=${cfg.ethernet.macAddress}''}
+    ${optionalString (cfg.wifi.macAddress != null)
+      ''wifi.cloned-mac-address=${cfg.wifi.macAddress}''}
   '';
 
   /*
@@ -140,6 +144,34 @@ in {
         '';
       };
 
+      ethernet.macAddress = mkOption {
+        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));
+        default = null;
+        example = "00:11:22:33:44:55";
+        description = ''
+          "XX:XX:XX:XX:XX:XX": MAC address of the interface.
+          <literal>permanent</literal>: use the permanent MAC address of the device.
+          <literal>preserve</literal>: don’t change the MAC address of the device upon activation.
+          <literal>random</literal>: generate a randomized value upon each connect.
+          <literal>stable</literal>: generate a stable, hashed MAC address.
+          See <link xlink:href="https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/">MAC Address Spoofing in NetworkManager 1.4.0 – Thomas Haller's Blog</link> for more information.
+        '';
+      };
+
+      wifi.macAddress = mkOption {
+        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));
+        default = null;
+        example = "random";
+        description = ''
+          "XX:XX:XX:XX:XX:XX": MAC address of the interface.
+          <literal>permanent</literal>: use the permanent MAC address of the device.
+          <literal>preserve</literal>: don’t change the MAC address of the device upon activation.
+          <literal>random</literal>: generate a randomized value upon each connect.
+          <literal>stable</literal>: generate a stable, hashed MAC address.
+          See <link xlink:href="https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/">MAC Address Spoofing in NetworkManager 1.4.0 – Thomas Haller's Blog</link> for more information.
+        '';
+      };
+
       dispatcherScripts = mkOption {
         type = types.listOf (types.submodule {
           options = {
