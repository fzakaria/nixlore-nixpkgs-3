From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: pass LDFLAGS_EX_BE for all cross builds
Date: Mon, 21 Dec 2026 00:19:41 +0000
Message-ID: <605270.patch.cecd492d79c4@nixpkgs.nixlore.dev>
In-Reply-To: <605270@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270/commits/cecd492d79c486091deb7193b866d3bfa2e5a8dc
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also applies to cross builds where `canExecute` is true, for
example `pkgsCross.musl64.postgresql` on x86_64-linux.

`pkgsStatic` would be such a case as well, but building PostgreSQL in
that is not supported anyway - and the failure related to loading shared
objects would still be there anyway.

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/servers/sql/postgresql/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index cfd6151c6a82..d47fba2d06cb 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -338,8 +338,8 @@ stdenv'.mkDerivation (finalAttrs: {
     ++
       lib.optionals
         (
-          (!stdenv'.hostPlatform.isDarwin)
-          && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform))
+          !stdenv'.hostPlatform.isDarwin
+          && !(lib.systems.equals stdenv'.buildPlatform stdenv'.hostPlatform)
           && atLeast "16"
         )
         [
