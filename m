From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kubernetes: ensure kubelet cert contains a well-formed user
Date: Sat, 09 Nov 2019 21:22:01 +0000
Message-ID: <73139.patch.dfc97f74fe33@nixpkgs.nixlore.dev>
In-Reply-To: <73139@nixpkgs.nixlore.dev>
References: <73139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73139/commits/dfc97f74fe3382417d89df64deada282e3b5bd82
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the hostname is empty, this otherwise gets generated as
`system:node:`, which causes problems during node registration.
---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 250da4c807ec..793f44a22db1 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -6,6 +6,12 @@ let
   top = config.services.kubernetes;
   cfg = top.kubelet;
 
+  kubeletRbacUser =
+    if top.kubelet.hostname == "" then
+      throw "kubelet.hostname must be set. This is probably caused by networking.hostName being empty."
+    else
+      "system:node:${top.kubelet.hostname}";
+
   cniConfig =
     if cfg.cni.config != [] && cfg.cni.configDir != null then
       throw "Verbatim CNI-config and CNI configDir cannot both be set."
@@ -313,7 +319,7 @@ in
         };
         kubeletClient = mkCert {
           name = "kubelet-client";
-          CN = "system:node:${top.kubelet.hostname}";
+          CN = kubeletRbacUser;
           fields = {
             O = "system:nodes";
           };
