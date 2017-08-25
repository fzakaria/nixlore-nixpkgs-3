From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove pause from tests
Date: Fri, 25 Aug 2017 21:51:12 +0000
Message-ID: <28575.patch.5301f4ffe7b5@nixpkgs.nixlore.dev>
In-Reply-To: <28575@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575/commits/5301f4ffe7b56ea2316482d14b2bcabc489adc61
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
index 4c9d9aad0e2d..fb01cb1b931f 100644
--- a/nixos/modules/services/cluster/kubernetes.nix
+++ b/nixos/modules/services/cluster/kubernetes.nix
@@ -8,13 +8,6 @@ let
   skipAttrs = attrs: map (filterAttrs (k: v: k != "enable"))
     (filter (v: !(hasAttr "enable" v) || v.enable) attrs);
 
-  infraContainer = pkgs.dockerTools.buildImage {
-    name = "pause";
-    tag = "latest";
-    contents = cfg.package.pause;
-    config.Cmd = "/bin/pause";
-  };
-
   kubeconfig = pkgs.writeText "kubeconfig" (builtins.toJSON {
     apiVersion = "v1";
     kind = "Config";
@@ -601,7 +594,6 @@ in {
         after = [ "network.target" "docker.service" "kube-apiserver.service" ];
         path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables ];
         preStart = ''
-          docker load < ${infraContainer}
           rm /opt/cni/bin/* || true
           ${concatMapStringsSep "\n" (p: "ln -fs ${p.plugins}/* /opt/cni/bin") cfg.kubelet.cni.packages}
         '';
