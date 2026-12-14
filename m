From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nilaway: use buildGoLatestModule since it does analysis
Date: Mon, 14 Dec 2026 13:30:19 +0000
Message-ID: <602321.patch.718ebbe6690c@nixpkgs.nixlore.dev>
In-Reply-To: <602321@nixpkgs.nixlore.dev>
References: <602321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602321/commits/718ebbe6690c85205b34c3644bb95b868db24a91
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nilaway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index ac1dd9885582..f1058eabd10a 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   unstableGitUpdater,
 }:
 
-buildGoModule {
+buildGoLatestModule {
   pname = "nilaway";
   version = "0-unstable-2025-03-07";
 
