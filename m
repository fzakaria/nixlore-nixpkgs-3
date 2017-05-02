From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] kubernetes module: fix cidr ranges
Date: Tue, 02 May 2017 05:08:33 +0000
Message-ID: <25426.patch.0ba934a431af@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426/commits/0ba934a431af93499d0440140c40061787dc5de9
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 0a14340be091..b65c5035fc64 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -313,7 +313,7 @@ in {
           A CIDR notation IP range from which to assign service cluster IPs.
           This must not overlap with any IP ranges assigned to nodes for pods.
         '';
-        default = "10.10.10.10/24";
+        default = "10.0.0.0/24";
         type = types.str;
       };
 
@@ -715,7 +715,7 @@ in {
 
     clusterCidr = mkOption {
       description = "Kubernetes controller manager and proxy CIDR Range for Pods in cluster.";
-      default = "10.10.0.0/16";
+      default = "10.1.0.0/16";
       type = types.str;
     };
 
