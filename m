From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] matterircd: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:44 +0000
Message-ID: <605512.patch.c2a984c3e47e@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/c2a984c3e47e716cf86257c2693d18af5473e741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/matterircd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matterircd/package.nix b/pkgs/by-name/ma/matterircd/package.nix
index 4245ee3c7496..dd9c85781fe8 100644
--- a/pkgs/by-name/ma/matterircd/package.nix
+++ b/pkgs/by-name/ma/matterircd/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Minimal IRC server bridge to Mattermost";
     mainProgram = "matterircd";
