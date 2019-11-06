From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: Add more valid values for RequiredForOnline
Date: Wed, 06 Nov 2019 12:17:14 +0000
Message-ID: <72888.patch.0aeaf4dfe053@nixpkgs.nixlore.dev>
In-Reply-To: <72888@nixpkgs.nixlore.dev>
References: <72888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72888/commits/0aeaf4dfe05380c103285e3168b6e91e28bd04d6
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RequiredForOnline` allows for a boolean value or operational state.
This adds the values for all valid the operational states.
---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 85a106527fe0..f3fdb2fbbfda 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -276,7 +276,7 @@ let
     (assertValueOneOf "ARP" boolValues)
     (assertValueOneOf "Multicast" boolValues)
     (assertValueOneOf "Unmanaged" boolValues)
-    (assertValueOneOf "RequiredForOnline" boolValues)
+    (assertValueOneOf "RequiredForOnline" (boolValues ++ ["off" "no-carrier" "dormant" "degraded-carrier" "carrier" "degraded" "enslaved" "routable"]))
   ];
 
 
