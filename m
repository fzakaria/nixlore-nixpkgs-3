From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nilaway: Use unstable git updater
Date: Mon, 14 Dec 2026 13:30:18 +0000
Message-ID: <602321.patch.bc27bb53bd56@nixpkgs.nixlore.dev>
In-Reply-To: <602321@nixpkgs.nixlore.dev>
References: <602321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602321/commits/bc27bb53bd568b54b56800e49ca4496ccecf65c7
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the unstable git updater since the repo doesn't have any releases.
---
 pkgs/by-name/ni/nilaway/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index adb76afee104..ac1dd9885582 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 buildGoModule {
@@ -31,6 +32,8 @@ buildGoModule {
     unset subPackages
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Static Analysis tool to detect potential Nil panics in Go code";
     homepage = "https://github.com/uber-go/nilaway";
