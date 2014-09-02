From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/network-interfaces: Validate the subnets for ipv4 routes
Date: Tue, 02 Sep 2014 04:13:40 +0000
Message-ID: <3929.patch.47bcd4d97a13@nixpkgs.nixlore.dev>
In-Reply-To: <3929@nixpkgs.nixlore.dev>
References: <3929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3929/commits/47bcd4d97a139c9e60bff167673cf99d7ca61896
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 8229885cfb5e..0ff3546ffb49 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -571,10 +571,14 @@ in
         assertion = cfg.defaultGateway != null -> length gatewayInterfaces == 1;
         message = "Could not determine which interface communicates to the default gateway.";
       }
-      ] ++ flip map interfaces (i: {
-        assertion = i.subnetMask == null;
-        message = "The networking.interfaces.${i.name}.subnetMask option is defunct. Use prefixLength instead.";
-      });
+      ] ++ flatten (flip map interfaces (i: [ {
+          assertion = i.subnetMask == null;
+          message = "The networking.interfaces.${i.name}.subnetMask option is defunct. Use prefixLength instead.";
+        } ] ++ flip map i.routes4 (r: {
+          assertion = r.address != "default" -> subnetOf r.address 32 == subnetOf r.address r.prefixLength;
+          message = "Route ${r.address}/${r.prefixLength} must use the base address in the subnet";
+        })
+      ));
 
     boot.kernelModules = [ ]
       ++ optional cfg.enableIPv6 "ipv6"
