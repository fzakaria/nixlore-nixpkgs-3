From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: kubernetes: use /run instead of /var/run
Date: Sun, 09 Dec 2018 21:55:38 +0000
Message-ID: <51801.patch.8a1578ac379a@nixpkgs.nixlore.dev>
In-Reply-To: <51801@nixpkgs.nixlore.dev>
References: <51801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51801/commits/8a1578ac379acaa9c9a51258ac2d4ade7b0029bd
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 6f3c45b29bf2..d1e90530e99d 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -1014,10 +1014,10 @@ in {
             --leader-elect=${boolToString cfg.controllerManager.leaderElect} \
             ${if (cfg.controllerManager.serviceAccountKeyFile!=null)
               then "--service-account-private-key-file=${cfg.controllerManager.serviceAccountKeyFile}"
-              else "--service-account-private-key-file=/var/run/kubernetes/apiserver.key"} \
+              else "--service-account-private-key-file=/run/kubernetes/apiserver.key"} \
             ${if (cfg.controllerManager.rootCaFile!=null)
               then "--root-ca-file=${cfg.controllerManager.rootCaFile}"
-              else "--root-ca-file=/var/run/kubernetes/apiserver.crt"} \
+              else "--root-ca-file=/run/kubernetes/apiserver.crt"} \
             ${if (cfg.clusterCidr!=null)
               then "--cluster-cidr=${cfg.clusterCidr} --allocate-node-cidrs=true"
               else "--allocate-node-cidrs=false"} \
@@ -1132,7 +1132,7 @@ in {
 
       systemd.tmpfiles.rules = [
         "d /opt/cni/bin 0755 root root -"
-        "d /var/run/kubernetes 0755 kubernetes kubernetes -"
+        "d /run/kubernetes 0755 kubernetes kubernetes -"
         "d /var/lib/kubernetes 0755 kubernetes kubernetes -"
       ];
 
