From: "Taylor \"Nekroze\" Lawson" <nekroze.lawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kubernetes ABAC policy file fix
Date: Sat, 10 Jun 2017 02:20:31 +0000
Message-ID: <26499.patch.349451a241ec@nixpkgs.nixlore.dev>
In-Reply-To: <26499@nixpkgs.nixlore.dev>
References: <26499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26499/commits/349451a241ec087c30a777a0c0edec208dd00a04
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the incorrect nix map that generates the Kubernetes policy file
---
 nixos/modules/services/cluster/kubernetes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
index f58306ab63ed..68917af5094c 100644
--- a/nixos/modules/services/cluster/kubernetes.nix
+++ b/nixos/modules/services/cluster/kubernetes.nix
@@ -40,7 +40,7 @@ let
   });
 
   policyFile = pkgs.writeText "kube-policy"
-    concatStringsSep "\n" (map (builtins.toJSON cfg.apiserver.authorizationPolicy));
+    (concatStringsSep "\n" (map builtins.toJSON cfg.apiserver.authorizationPolicy));
 
   cniConfig = pkgs.buildEnv {
     name = "kubernetes-cni-config";
