From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gobuster: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:37:46 +0000
Message-ID: <605542.patch.6a63deca7260@nixpkgs.nixlore.dev>
In-Reply-To: <605542@nixpkgs.nixlore.dev>
References: <605542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605542/commits/6a63deca7260a9f7247ff5e40c008ee1f1a15876
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/go/gobuster/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gobuster/package.nix b/pkgs/by-name/go/gobuster/package.nix
index 0588ab19d823..fb9c066460d5 100644
--- a/pkgs/by-name/go/gobuster/package.nix
+++ b/pkgs/by-name/go/gobuster/package.nix
@@ -18,6 +18,7 @@ buildGoModule rec {
   __darwinAllowLocalNetworking = true;
 
   vendorHash = "sha256-rTN8omPTfSVfp/ythGWxVyq6rR7tJCN2znwMGixiw90=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
