From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] networkmanager service: create common `macAddress` option type
Date: Fri, 03 Mar 2017 21:59:04 +0000
Message-ID: <23464.patch.418b55ebdb33@nixpkgs.nixlore.dev>
In-Reply-To: <23464@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464/commits/418b55ebdb33d4914ad05e225437c53972e624fe
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/networkmanager.nix    | 42 +++++++------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 4fd052314140..7255ffc5af4b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -75,6 +75,19 @@ let
     "pre-down" = "pre-down.d/";
   };
 
+  macAddressOpt = mkOption {
+    type = types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]);
+    default = "preserve";
+    example = "00:11:22:33:44:55";
+    description = ''
+      "XX:XX:XX:XX:XX:XX": MAC address of the interface.
+      <literal>permanent</literal>: use the permanent MAC address of the device.
+      <literal>preserve</literal>: don’t change the MAC address of the device upon activation.
+      <literal>random</literal>: generate a randomized value upon each connect.
+      <literal>stable</literal>: generate a stable, hashed MAC address.
+    '';
+  };
+
 in {
 
   ###### interface
@@ -142,33 +155,8 @@ in {
         '';
       };
 
-      ethernet.macAddress = mkOption {
-        type = types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]);
-        default = "preserve";
-        example = "00:11:22:33:44:55";
-        description = ''
-          "XX:XX:XX:XX:XX:XX": MAC address of the interface.
-          <literal>permanent</literal>: use the permanent MAC address of the device.
-          <literal>preserve</literal>: don’t change the MAC address of the device upon activation.
-          <literal>random</literal>: generate a randomized value upon each connect.
-          <literal>stable</literal>: generate a stable, hashed MAC address.
-          See <link xlink:href="https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/">MAC Address Spoofing in NetworkManager 1.4.0 – Thomas Haller's Blog</link> for more information.
-        '';
-      };
-
-      wifi.macAddress = mkOption {
-        type = types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]);
-        default = "preserve";
-        example = "random";
-        description = ''
-          "XX:XX:XX:XX:XX:XX": MAC address of the interface.
-          <literal>permanent</literal>: use the permanent MAC address of the device.
-          <literal>preserve</literal>: don’t change the MAC address of the device upon activation.
-          <literal>random</literal>: generate a randomized value upon each connect.
-          <literal>stable</literal>: generate a stable, hashed MAC address.
-          See <link xlink:href="https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/">MAC Address Spoofing in NetworkManager 1.4.0 – Thomas Haller's Blog</link> for more information.
-        '';
-      };
+      ethernet.macAddress = macAddressOpt;
+      wifi.macAddress = macAddressOpt;
 
       dispatcherScripts = mkOption {
         type = types.listOf (types.submodule {
