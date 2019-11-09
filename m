From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 09 Nov 2019 21:22:02 +0000
Message-ID: <73139.patch.183a7f719073@nixpkgs.nixlore.dev>
In-Reply-To: <73139@nixpkgs.nixlore.dev>
References: <73139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73139/commits/183a7f719073db86c810db73eb988b3eb48b0940
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Danielle <dani@builds.terrible.systems>
---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 793f44a22db1..02dffa245b3b 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -7,10 +7,10 @@ let
   cfg = top.kubelet;
 
   kubeletRbacUser =
-    if top.kubelet.hostname == "" then
+    if cfg.hostname == "" then
       throw "kubelet.hostname must be set. This is probably caused by networking.hostName being empty."
     else
-      "system:node:${top.kubelet.hostname}";
+      "system:node:${cfg.hostname}";
 
   cniConfig =
     if cfg.cni.config != [] && cfg.cni.configDir != null then
