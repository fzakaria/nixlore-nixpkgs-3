From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] pat: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:48 +0000
Message-ID: <605512.patch.490ac996cff5@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/490ac996cff5ada596b09ff4fc12fa7feaa92c3e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/pat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
index 761629045753..00b282056620 100644
--- a/pkgs/by-name/pa/pat/package.nix
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -37,6 +37,8 @@ buildGoModule (finalAttrs: {
     installManPage man/pat-configure.1 man/pat.1
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Cross-platform Winlink client written in Go";
     homepage = "https://getpat.io/";
