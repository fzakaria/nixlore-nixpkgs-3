From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] goeland: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:41 +0000
Message-ID: <605512.patch.177207d3b359@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/177207d3b3593f052eece9c3649b2907da52692f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/go/goeland/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goeland/package.nix b/pkgs/by-name/go/goeland/package.nix
index 3c275b7a793b..b054ae543955 100644
--- a/pkgs/by-name/go/goeland/package.nix
+++ b/pkgs/by-name/go/goeland/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
 
   passthru.tests.nixos = nixosTests.goeland;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Alternative to rss2email written in golang with many filters";
     mainProgram = "goeland";
