From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openvpn: support setting IP forwarding
Date: Fri, 21 Jun 2019 03:23:42 +0000
Message-ID: <63599.patch.56559680a13a@nixpkgs.nixlore.dev>
In-Reply-To: <63599@nixpkgs.nixlore.dev>
References: <63599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63599/commits/56559680a13adf8c0c78f537c7c1be94c7aec7a5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index f47122ee70bf..ca2a000c2f64 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -78,6 +78,14 @@ in
 
   options = {
 
+    services.openvpn.enableForwarding = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Set up IP forwarding on the host.
+      '';
+      };
+
     services.openvpn.servers = mkOption {
       default = {};
 
@@ -211,6 +219,8 @@ in
 
     boot.kernelModules = [ "tun" ];
 
+    boot.kernel.sysctl = lib.mkIf cfg.enableForwarding { "net.ipv4.ip_forward" = true; };
+
   };
 
 }
