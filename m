From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] services: IPFS refactor
Date: Sun, 30 Oct 2016 19:47:55 +0000
Message-ID: <20004.patch.5795467a54b3@nixpkgs.nixlore.dev>
In-Reply-To: <20004@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004/commits/5795467a54b3db00b895711811af7d4b4e7bd828
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 nixos/modules/services/network-filesystems/ipfs.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index a1045a0bc799..56a6cb06b189 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -8,9 +8,7 @@ let
   cfg = config.services.ipfs;
 
 
-  ipfsFlags = ''${if cfg.autoMigrate then "--migrate" else ""}
-                ${if cfg.enableGC    then "--enable-gc" else ""}
-                ${toString cfg.extraFlags}'';
+  ipfsFlags = ''${if cfg.autoMigrate then "--migrate" else ""} ${if cfg.enableGC then "--enable-gc" else ""} ${toString cfg.extraFlags}'';
 
 in
 
@@ -98,8 +96,7 @@ in
 
       preStart =
         ''
-          mkdir -m 0755 -p ${cfg.dataDir}
-          chown ${cfg.user}:${cfg.group} ${cfg.dataDir}
+          install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
           if [[ ! -d ${cfg.dataDir}/.ipfs ]]; then
             cd ${cfg.dataDir}
             ${pkgs.runit}/bin/chpst -u "${cfg.user}:${cfg.group}" ipfs init
@@ -108,7 +105,6 @@ in
 
       serviceConfig = {
         ExecStart = "${ipfs}/bin/ipfs daemon ${ipfsFlags}";
-        Type = "simple";
         User = cfg.user;
         Group = cfg.group;
         PermissionsStartOnly = true;
