From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] seaweedfs-worker: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:19 +0000
Message-ID: <605519.patch.1b408eef0531@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/1b408eef05317540c2ca205f0bdd59bf6a91a009
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/se/seaweedfs-worker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
index 5c2d383730cf..00172d4bcdf0 100644
--- a/pkgs/by-name/se/seaweedfs-worker/package.nix
+++ b/pkgs/by-name/se/seaweedfs-worker/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
