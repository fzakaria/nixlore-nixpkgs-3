From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/83] hakuneko: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:43 +0000
Message-ID: <38858.patch.35b55116950d@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/35b55116950dae133967e3606bb36871f20575eb
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hakuneko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
index be5e1371cd45..5afc7202c780 100644
--- a/pkgs/tools/misc/hakuneko/default.nix
+++ b/pkgs/tools/misc/hakuneko/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, wxGTK30, openssl, curl }:
+{ stdenv, fetchurl, wxGTK_3, openssl, curl }:
 
 stdenv.mkDerivation rec {
   name = "hakuneko-${version}";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
        --replace /bin/bash $shell
     '';
 
-  buildInputs = [ wxGTK30 openssl curl ];
+  buildInputs = [ wxGTK_3 openssl curl ];
 
   meta = {
     description = "Manga downloader";
