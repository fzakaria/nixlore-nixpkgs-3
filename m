From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Replace types.string with types.str
Date: Mon, 13 Feb 2017 18:38:18 +0000
Message-ID: <22755.patch.e5809e16802b@nixpkgs.nixlore.dev>
In-Reply-To: <22755@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755/commits/e5809e16802b218d6bd2e5cbf84227a57d967f15
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/keepalived/default.nix |  2 +-
 .../networking/keepalived/virtual-ip-options.nix       | 10 +++++-----
 .../services/networking/keepalived/vrrp-options.nix    |  8 ++++----
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index ae9977f9c913..378cd9365848 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -121,7 +121,7 @@ in
         };
 
         socket = mkOption {
-          type = types.nullOr types.string;
+          type = types.nullOr types.str;
           default = null;
           description = ''
             Socket to use for connecting to SNMP master agent. If this value is
diff --git a/nixos/modules/services/networking/keepalived/virtual-ip-options.nix b/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
index dbbe2c8c7e8d..1b8889b1b472 100644
--- a/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
+++ b/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
@@ -5,14 +5,14 @@ with lib;
   options = {
 
     addr = mkOption {
-      type = types.string;
+      type = types.str;
       description = ''
         IP address, optionally with a netmask: IPADDR[/MASK]
       '';
     };
 
     brd = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
         The broadcast address on the interface.
@@ -20,7 +20,7 @@ with lib;
     };
 
     dev = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
         The name of the device to add the address to.
@@ -28,7 +28,7 @@ with lib;
     };
 
     scope = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
         The scope of the area where this address is valid.
@@ -36,7 +36,7 @@ with lib;
     };
 
     label = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
         Each address may be tagged with a label string. In order to preserve
diff --git a/nixos/modules/services/networking/keepalived/vrrp-options.nix b/nixos/modules/services/networking/keepalived/vrrp-options.nix
index e941050c10fa..79eff3ae5419 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-options.nix
@@ -5,7 +5,7 @@ with lib;
   options = {
 
     interface = mkOption {
-      type = types.string;
+      type = types.str;
       description = ''
         Interface for inside_network, bound by vrrp.
       '';
@@ -59,7 +59,7 @@ with lib;
     };
 
     vmacInterface = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
          Name of the vmac interface to use. keepalived will come up with a name
@@ -76,7 +76,7 @@ with lib;
     };
 
     unicastSrcIp = mkOption {
-      type = types.nullOr types.string;
+      type = types.nullOr types.str;
       default = null;
       description = ''
          Default IP for binding vrrpd is the primary IP on interface. If you
@@ -86,7 +86,7 @@ with lib;
     };
 
     unicastPeers = mkOption {
-      type = types.listOf types.string;
+      type = types.listOf types.str;
       default = [];
       description = ''
         Do not send VRRP adverts over VRRP multicast group. Instead it sends
