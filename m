From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] seaweedfs-vector: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:17 +0000
Message-ID: <605519.patch.c9d71a4d2789@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/c9d71a4d2789048329ef6a74475086654db77e39
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/se/seaweedfs-vector/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-vector/package.nix b/pkgs/by-name/se/seaweedfs-vector/package.nix
index 0d78aa648624..ca450dbdad8c 100644
--- a/pkgs/by-name/se/seaweedfs-vector/package.nix
+++ b/pkgs/by-name/se/seaweedfs-vector/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
