From: =?utf-8?q?Kristoffer_Th=C3=B8mt_Ravneberg?= <ktra@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ceph: Run ceph with disk permissions
Date: Mon, 25 Jun 2018 11:27:35 +0000
Message-ID: <42560.patch.bcc6447af1a3@nixpkgs.nixlore.dev>
In-Reply-To: <42560@nixpkgs.nixlore.dev>
References: <42560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42560/commits/bcc6447af1a3c81ec83de6bfaeadda423b4d183c
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ceph.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 24f991adcee5..57d2d343d332 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -23,6 +23,7 @@ let
     wantedBy = [ "ceph-${daemonType}.target" ];
 
     serviceConfig = {
+      User = "ceph";
       LimitNOFILE = 1048576;
       LimitNPROC = 1048576;
       Environment = "CLUSTER=${clusterName}";
@@ -34,7 +35,7 @@ let
       Restart = "on-failure";
       StartLimitBurst = "5";
       StartLimitInterval = "30min";
-      ExecStart = "${ceph.out}/bin/${if daemonType == "rgw" then "radosgw" else "ceph-${daemonType}"} -f --cluster ${clusterName} --id ${if daemonType == "rgw" then "client.${daemonId}" else daemonId} --setuser ceph --setgroup ceph";
+      ExecStart = "${ceph.out}/bin/${if daemonType == "rgw" then "radosgw" else "ceph-${daemonType}"} -f --cluster ${clusterName} --id ${if daemonType == "rgw" then "client.${daemonId}" else daemonId}";
     } // extraServiceConfig
       // optionalAttrs (daemonType == "osd") { ExecStartPre = "${ceph.out}/libexec/ceph/ceph-osd-prestart.sh --id ${daemonId} --cluster ${clusterName}"; };
     } // optionalAttrs (builtins.elem daemonType [ "mds" "mon" "rgw" "mgr" ]) { preStart = ''
@@ -337,8 +338,9 @@ in
       name = "ceph";
       uid = config.ids.uids.ceph;
       description = "Ceph daemon user";
+      group = "ceph";
+      extraGroups = [ "disk" ];
     };
-
     users.extraGroups = singleton {
       name = "ceph";
       gid = config.ids.gids.ceph;
