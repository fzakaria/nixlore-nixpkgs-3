From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/networkd: do not require gateway for routes
Date: Thu, 06 Sep 2018 23:46:50 +0000
Message-ID: <46235.patch.ecf73103abf1@nixpkgs.nixlore.dev>
In-Reply-To: <46235@nixpkgs.nixlore.dev>
References: <46235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46235/commits/ecf73103abf1897a3121de2c7e87490b437266aa
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A route via a tunnel interface does not require a gateway to be
specified, so do not check for the Gateway= field on routes at all.
---
 nixos/modules/system/boot/networkd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 5f1de572e5b1..63a6f7fbe099 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -208,7 +208,6 @@ let
       "InitialCongestionWindow" "InitialAdvertisedReceiveWindow" "QuickAck"
       "MTUBytes"
     ])
-    (assertHasField "Gateway")
   ];
 
   checkDhcp = checkUnitConfig "DHCP" [
