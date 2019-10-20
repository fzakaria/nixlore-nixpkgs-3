From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix description for services.kubernetes.addonManager.enable
Date: Sun, 20 Oct 2019 15:49:17 +0000
Message-ID: <71448.patch.5ea0989b6cf8@nixpkgs.nixlore.dev>
In-Reply-To: <71448@nixpkgs.nixlore.dev>
References: <71448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71448/commits/5ea0989b6cf8039af53ff18e0682b1dcbc5b4eb7
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkEnableOption` already prefixes the description with
"Whether to enable"
---
 nixos/modules/services/cluster/kubernetes/addon-manager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
index 17f2dde31a71..639748503e37 100644
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
@@ -62,7 +62,7 @@ in
       '';
     };
 
-    enable = mkEnableOption "Whether to enable Kubernetes addon manager.";
+    enable = mkEnableOption "Kubernetes addon manager.";
   };
 
   ###### implementation
