From: "Kevin Liu" <kevin@potatofrom.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-dashboard: raise memory limit to 250MB
Date: Tue, 22 May 2018 01:07:35 +0000
Message-ID: <40905.patch.b6f2e75d75a0@nixpkgs.nixlore.dev>
In-Reply-To: <40905@nixpkgs.nixlore.dev>
References: <40905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40905/commits/b6f2e75d75a0bd53bb207b7b1b210881c73c9e59
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my cluster, I often get OOM errors that cause the dashboard to crash just by going over 50MB.
---
 nixos/modules/services/cluster/kubernetes/dashboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/dashboard.nix b/nixos/modules/services/cluster/kubernetes/dashboard.nix
index e331889b9dd5..d27389b6a1c7 100644
--- a/nixos/modules/services/cluster/kubernetes/dashboard.nix
+++ b/nixos/modules/services/cluster/kubernetes/dashboard.nix
@@ -70,7 +70,7 @@ in {
                 resources = {
                   limits = {
                     cpu = "100m";
-                    memory = "50Mi";
+                    memory = "250Mi";
                   };
                   requests = {
                     cpu = "100m";
