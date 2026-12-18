From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] ocf-resource-agents: enable strictDeps, structuredAttrs
Date: Fri, 18 Dec 2026 23:04:06 +0000
Message-ID: <604439.patch.710ea4e10327@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/710ea4e10327619dd9648776c3ddc8798645031a
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocf-resource-agents/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/oc/ocf-resource-agents/package.nix b/pkgs/by-name/oc/ocf-resource-agents/package.nix
index f86d1bb1e9d5..8a6308f98497 100644
--- a/pkgs/by-name/oc/ocf-resource-agents/package.nix
+++ b/pkgs/by-name/oc/ocf-resource-agents/package.nix
@@ -68,6 +68,8 @@ let
       ]
     );
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://github.com/ClusterLabs/resource-agents";
       description = "Combined repository of OCF agents from the RHCS and Linux-HA projects";
@@ -95,6 +97,9 @@ runCommand "ocf-resource-agents"
     passthru.inputs = {
       inherit resource-agentsForOCF drbdForOCF pacemakerForOCF;
     };
+
+    strictDeps = true;
+    __structuredAttrs = true;
   }
   ''
     mkdir -p $out/usr/lib/ocf
