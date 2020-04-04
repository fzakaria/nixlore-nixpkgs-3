From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces: assertion for DHCP on bridges
Date: Sat, 04 Apr 2020 00:03:01 +0000
Message-ID: <84221.patch.54ad1864617e@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221/commits/54ad1864617eb2a66b762e67d9a6ea06641bcbbf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assert that the user doesn't have a bridge configured while
networking.useDHCP is true. Due to new behaviour of dhcpcd [0], this
would result in the bridge not getting an address via DHCP, regardless
of wether it has networking.interfaces.<name?>.useDHCP set or not.

[0] https://roy.marples.name/archives/dhcpcd-discuss/0002621.html
---
 nixos/modules/tasks/network-interfaces.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index cef9c38c2e30..19bb0655af21 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -976,6 +976,17 @@ in
           Temporary addresses are only needed when IPv6 is enabled.
         '';
       })) ++ [
+        {
+          assertion = cfg.useDHCP -> cfg.bridges == {};
+          message = ''
+            There are the bridges [ ${builtins.toString (builtins.attrNames cfg.bridges)} ] configured while `networking.useDHCP` is enabled.
+            dhcpcd doesn't give IPv4 addresses to bridges by default anymore,
+            so you have to set `networking.useDHCP = false` and then whitelist
+            every interface you need DHCP on with
+            `networking.interfaces.<name?>.useDHCP = true`.
+          '';
+        }
+      ] ++ [
         {
           assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
           message = "Invalid value given to the networking.hostId option.";
