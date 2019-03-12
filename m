From: "Markus" <john.subscriber@markus.institute>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flannel: Add iptables package to service path
Date: Tue, 12 Mar 2019 15:08:09 +0000
Message-ID: <57524.patch.8472e6331398@nixpkgs.nixlore.dev>
In-Reply-To: <57524@nixpkgs.nixlore.dev>
References: <57524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57524/commits/8472e63313982acc8ad4f416a54cb086c42f4913
X-GitHub-Login: markus2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/flannel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/flannel.nix b/nixos/modules/services/networking/flannel.nix
index ec702cdc6ff4..c1f778ac139a 100644
--- a/nixos/modules/services/networking/flannel.nix
+++ b/nixos/modules/services/networking/flannel.nix
@@ -161,6 +161,7 @@ in {
         FLANNELD_KUBECONFIG_FILE = cfg.kubeconfig;
         NODE_NAME = cfg.nodeName;
       };
+      path = [ pkgs.iptables ];
       preStart = ''
         mkdir -p /run/flannel
         touch /run/flannel/docker
