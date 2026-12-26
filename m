From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocf-resource-agents: enable strictDeps, structuredAttrs
Date: Sat, 26 Dec 2026 21:46:21 +0000
Message-ID: <607785.patch.d8cdcbf119e2@nixpkgs.nixlore.dev>
In-Reply-To: <607785@nixpkgs.nixlore.dev>
References: <607785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607785/commits/d8cdcbf119e24f2dc2d1cf15dedad9db6b653e78
X-GitHub-Login: SFrijters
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
