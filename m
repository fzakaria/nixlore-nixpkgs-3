From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] Fix libelf build on Illumos
Date: Wed, 27 Aug 2014 14:48:45 +0000
Message-ID: <3816.patch.72e4cbb9e970@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/72e4cbb9e970a3aef5b1b8082f8487b8634404e1
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libelf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index d9436456d0d4..cfe866f8f725 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (rec {
 
   doCheck = true;
 
+  buildInputs = [ gettext ];
+
   meta = {
     description = "Libelf, an ELF object file access library";
 
