From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 16:45:29 +0000
Message-ID: <73061.patch.d35ba101c556@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061/commits/d35ba101c55682371262d272b0235b3f4713c42e
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 679d5e8bd5089b6c824a8d0d3d541c3a142460f7.
Services samba-smbd, samba-nmbd and samba-winbind are part of
samba.target, which already has an After=network.target
---
 nixos/modules/services/network-filesystems/samba.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 83995d281792..0315c1c71ee3 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -40,7 +40,6 @@ let
   daemonService = appName: args:
     { description = "Samba Service Daemon ${appName}";
 
-      after = [ "network.target" ];
       requiredBy = [ "samba.target" ];
       partOf = [ "samba.target" ];
 
