From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/55] vms module: auto-assign IP and MAC addresses
Date: Sat, 10 Feb 2018 22:15:18 +0000
Message-ID: <34823.patch.07e6a38d4e51@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/07e6a38d4e51c49e93e3e9f12dcc7b4543398c1f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index c31e4112cfe1..e4ff8e520096 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -86,8 +86,15 @@ let
       };
     };
 
-    config = {
+    config =
+    let
+      id = 1 + lib.findFirstIndex (x: x == name) (attrNames cfg.machines);
+    in
+    {
       shared = genAttrs config.persistent (n: "${cfg.persistPath}/${name}${n}");
+      ip4 = mkDefault (genIPv4 (addToIPv4 (parseIPv4 cfg.ip4.address) id));
+      ip6 = mkDefault (genIPv6 (addToIPv6 (parseIPv6 cfg.ip6.address) id));
+      mac = mkDefault (genMAC  (addToMAC  (parseMAC "56:00:00:00:00:00") id));
     };
   };
 
