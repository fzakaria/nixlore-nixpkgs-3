From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kube-controller-manager service: Allow restarts on failure
Date: Tue, 13 Dec 2016 14:27:54 +0000
Message-ID: <21125.patch.69391e342322@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125/commits/69391e342322e2f3ac9efe1f312c15197eb3cf07
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
index fbf7412a6cd9..029b11ad98b7 100644
--- a/nixos/modules/services/cluster/kubernetes.nix
+++ b/nixos/modules/services/cluster/kubernetes.nix
@@ -737,6 +737,8 @@ in {
         wantedBy = [ "multi-user.target" ];
         after = [ "kube-apiserver.service" ];
         serviceConfig = {
+          RestartSec = "30s";
+          Restart = "on-failure";
           ExecStart = ''${cfg.package}/bin/kube-controller-manager \
             --address=${cfg.controllerManager.address} \
             --port=${toString cfg.controllerManager.port} \
