From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: pass LDFLAGS_EX_BE for cross builds
Date: Mon, 21 Dec 2026 00:19:41 +0000
Message-ID: <605270.patch.85073b6cd3a8@nixpkgs.nixlore.dev>
In-Reply-To: <605270@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270/commits/85073b6cd3a87ad8373328c1faeac5980dcf6cca
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index cfd6151c6a82..a101b6549f93 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -338,9 +338,7 @@ stdenv'.mkDerivation (finalAttrs: {
     ++
       lib.optionals
         (
-          (!stdenv'.hostPlatform.isDarwin)
-          && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform))
-          && atLeast "16"
+          (!stdenv'.hostPlatform.isDarwin) && (stdenv'.buildPlatform != stdenv'.hostPlatform) && atLeast "16"
         )
         [
           "LDFLAGS_EX_BE=-Wl,--export-dynamic"
