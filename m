From: "Dietrich Daroch" <dietr1ch@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Services,IPFS,Fix: Require the ipfs-migrator package for handling upgrades.
Date: Wed, 13 May 2020 07:22:36 +0000
Message-ID: <87723.patch.735c9a70d735@nixpkgs.nixlore.dev>
In-Reply-To: <87723@nixpkgs.nixlore.dev>
References: <87723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87723/commits/735c9a70d7355ecea68a231ea2cb8f88b4243076
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, the services get stuck on startup when the IPFS repo needs upgrades.
---
 nixos/modules/services/network-filesystems/ipfs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index 880f70ae1410..1f5c14d777d7 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -217,6 +217,9 @@ in {
         createHome = false;
         uid = config.ids.uids.ipfs;
         description = "IPFS daemon user";
+        packages = [
+          pkgs.ipfs-migrator
+        ];
       };
     };
 
