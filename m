From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/network-interfaces: Small bug fixes
Date: Tue, 02 Sep 2014 04:13:43 +0000
Message-ID: <3929.patch.f8cc98190f84@nixpkgs.nixlore.dev>
In-Reply-To: <3929@nixpkgs.nixlore.dev>
References: <3929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3929/commits/f8cc98190f84310c568e0136dd320024d1d2ae9b
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index cd3e6f072fa9..333a45178200 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -17,7 +17,7 @@ let
 
   ipToInt = address: fold (num: octet: num * 256 + octet) 0 (splitString "." address);
 
-  subnetOf = addresss: prefixLength: fold (num: _: num * 2)
+  subnetOf = address: prefixLength: fold (num: _: num * 2)
     (fold (num: _: num / 2) (ipToInt address) (range 1 (32-prefixLength)))
     (range 1 (32-prefixLength));
 
@@ -29,7 +29,7 @@ let
         address = data.ipAddress;
         prefixLength = data.prefixLength;
       })
-    then { inherit name prefixLength; } else [ ]
+    then { inherit name; inherit (data) prefixLength; } else [ ]
   ));
 
   gatewayInterfaces = flip sort unsortedGatewayInterfaces (a: b:
