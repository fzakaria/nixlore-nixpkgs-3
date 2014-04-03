From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] Fix libelf build on Illumos
Date: Thu, 03 Apr 2014 17:17:19 +0000
Message-ID: <2117.patch.df583e4a2b2d@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/df583e4a2b2d01f5e5087825db87d606f793cc2b
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libelf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index ac52876f887e..f194402f52f4 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (rec {
 
   doCheck = true;
 
+  buildInputs = [ gettext ];
+
   meta = {
     description = "Libelf, an ELF object file access library";
 
