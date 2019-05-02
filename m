From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: allow routes to overlap with other routes
Date: Thu, 02 May 2019 23:44:07 +0000
Message-ID: <60818.patch.194985b04fef@nixpkgs.nixlore.dev>
In-Reply-To: <60818@nixpkgs.nixlore.dev>
References: <60818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60818/commits/194985b04fefe946cd388e1198924312bb4495a3
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `ip route replace` was tripped-up by non-wireguard routes that overlap the wireguard routes.  This commit fixes that by using `ip route del` and `ip route add` separately, and also adds a metric of 10000 to avoid competing with local interfaces for traffic
---
 nixos/modules/services/networking/wireguard.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index dd3cb1af2716..e49f074f2120 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -276,11 +276,17 @@ let
 
           ip link set up dev ${name}
 
-          ${optionalString (values.allowedIPsAsRoutes != false) (concatStringsSep "\n" (concatMap (peer:
-              (map (allowedIP:
-                "ip route replace ${allowedIP} dev ${name} table ${values.table}"
-              ) peer.allowedIPs)
-            ) values.peers))}
+          ${optionalString (values.allowedIPsAsRoutes != false) ''
+            ip route show dev ${name} | while read ROUTE ; do
+              ip route del $ROUTE
+            done
+            ${concatStringsSep "\n" (concatMap (peer:
+                (map (allowedIP:
+                  "ip route add ${allowedIP} dev ${name} table ${values.table} metric 10000"
+                ) peer.allowedIPs)
+              ) values.peers)
+            }
+          ''}
 
           ${values.postSetup}
         '';
