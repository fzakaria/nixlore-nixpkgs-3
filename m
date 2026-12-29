From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netbird: don't condition netbird networkd config on useNetworkd
Date: Tue, 29 Dec 2026 15:49:55 +0000
Message-ID: <608982.patch.b5f7645a528e@nixpkgs.nixlore.dev>
In-Reply-To: <608982@nixpkgs.nixlore.dev>
References: <608982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608982/commits/b5f7645a528e527561675ecb2230cfce988f5706
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong and should not be done.
---
 nixos/modules/services/networking/netbird.nix | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index a7cf4e53a289..d5274c42abbd 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -556,19 +556,17 @@ in
         ];
       };
 
-      systemd.network.networks = mkIf config.networking.useNetworkd (
-        toClientAttrs (
-          client:
-          nameValuePair "50-netbird-${client.interface}" {
-            matchConfig = {
-              Name = client.interface;
-            };
-            linkConfig = {
-              Unmanaged = true;
-              ActivationPolicy = "manual";
-            };
-          }
-        )
+      systemd.network.networks = toClientAttrs (
+        client:
+        nameValuePair "50-netbird-${client.interface}" {
+          matchConfig = {
+            Name = client.interface;
+          };
+          linkConfig = {
+            Unmanaged = true;
+            ActivationPolicy = "manual";
+          };
+        }
       );
 
       # Prevent networkd from clearing NetBird's routes and routing policy rules, as `netbird service install` does.
