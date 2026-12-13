From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jspecify: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:07 +0000
Message-ID: <602002.patch.367cfad05b5f@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/367cfad05b5f99bb3b4866967eb06a06284828ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/js/jspecify/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
index 1cfc2178590f..1f2cdccaab7e 100644
--- a/pkgs/by-name/js/jspecify/package.nix
+++ b/pkgs/by-name/js/jspecify/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   gradleBuildTask = "assemble";
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   installPhase = ''
