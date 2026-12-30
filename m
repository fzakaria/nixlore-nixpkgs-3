From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rethinkdb: fix build with GCC 16 by using system jemalloc
Date: Wed, 30 Dec 2026 00:27:28 +0000
Message-ID: <609214.patch.c421743e3517@nixpkgs.nixlore.dev>
In-Reply-To: <609214@nixpkgs.nixlore.dev>
References: <609214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609214/commits/c421743e3517a532125a4654a78f22732f439dc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 47cb41550d9a687308eba40614fe82a2de8b7315)
---
 pkgs/by-name/re/rethinkdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/rethinkdb/package.nix b/pkgs/by-name/re/rethinkdb/package.nix
index 9e1cfd5891c8..f822aefded66 100644
--- a/pkgs/by-name/re/rethinkdb/package.nix
+++ b/pkgs/by-name/re/rethinkdb/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "--with-jemalloc"
+    "--dynamic=jemalloc"
     "--lib-path=${jemalloc}/lib"
   ];
 
