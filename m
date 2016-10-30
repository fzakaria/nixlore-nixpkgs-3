From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] services: use su/bash instead of runit
Date: Sun, 30 Oct 2016 19:47:56 +0000
Message-ID: <20004.patch.fc5cc8515e39@nixpkgs.nixlore.dev>
In-Reply-To: <20004@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004/commits/fc5cc8515e397ff69042b12696e622ed62a30710
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 nixos/modules/services/network-filesystems/ipfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index 56a6cb06b189..08946f16c482 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -92,14 +92,14 @@ in
 
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "local-fs.target" ];
-      path  = [ pkgs.ipfs pkgs.runit ];
+      path  = [ pkgs.ipfs pkgs.su pkgs.bash ];
 
       preStart =
         ''
           install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
           if [[ ! -d ${cfg.dataDir}/.ipfs ]]; then
             cd ${cfg.dataDir}
-            ${pkgs.runit}/bin/chpst -u "${cfg.user}:${cfg.group}" ipfs init
+            ${pkgs.su}/bin/su -s ${pkgs.bash}/bin/sh ${cfg.user} -c "${ipfs}/bin/ipfs init"
           fi
         '';
 
