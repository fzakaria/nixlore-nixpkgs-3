From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] spruce: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:51 +0000
Message-ID: <605512.patch.6ed7fe8878fa@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/6ed7fe8878fa9840b48251d04dc9c77d5aa3e29f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/spruce/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index 3a0d08aa6f0c..a7ed941b9566 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "BOSH template merge tool";
     mainProgram = "spruce";
