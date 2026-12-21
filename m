From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] ocm-cli: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:46 +0000
Message-ID: <605512.patch.ad3596989e6a@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/ad3596989e6a6677a98d8442a1f110bb1719ccfc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/oc/ocm-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index b6ab70fe023e..10d5ca70c6a1 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -47,6 +47,8 @@ buildGoModule (finalAttrs: {
       --fish <($out/bin/ocm completion fish)
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Open Component Model (OCM) is an open standard to describe software bills of delivery (SBOD)";
     longDescription = ''
