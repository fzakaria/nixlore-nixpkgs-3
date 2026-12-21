From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] seaweedfs-volume: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:18 +0000
Message-ID: <605519.patch.a33b4e6ce7d9@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/a33b4e6ce7d98a4e74901179e3ca38c4366d198e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/se/seaweedfs-volume/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-volume/package.nix b/pkgs/by-name/se/seaweedfs-volume/package.nix
index fedc7e1d5ef3..84c4143b4a88 100644
--- a/pkgs/by-name/se/seaweedfs-volume/package.nix
+++ b/pkgs/by-name/se/seaweedfs-volume/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
