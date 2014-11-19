From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] nixos/network-interfaces: Promote secondary addresses when primary addresses expire
Date: Wed, 19 Nov 2014 03:08:37 +0000
Message-ID: <5043.patch.7005e289dabb@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043/commits/7005e289dabb387bd835fdf7d9cdfc0e94e56359
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 6fb6b77adb91..ca6240ac0949 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -576,6 +576,7 @@ in
       optionalString hasBonds "options bonding max_bonds=0";
 
     boot.kernel.sysctl = {
+      "net.net.ipv4.conf.all.promote_secondaries" = true;
       "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
       "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
       "net.ipv4.conf.all_forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
