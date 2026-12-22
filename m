From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ipfs-cluster: start initialization with multi-user.target
Date: Tue, 22 Dec 2026 22:31:04 +0000
Message-ID: <606178.patch.e67adbfe5847@nixpkgs.nixlore.dev>
In-Reply-To: <606178@nixpkgs.nixlore.dev>
References: <606178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606178/commits/e67adbfe5847e1df5ce6be80815075a409904e78
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index bd048aa498d2..60fcdd9c833f 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -84,7 +84,7 @@ in
         pkgs.ipfs-cluster
       ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
         ExecStart = [
