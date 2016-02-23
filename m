From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang: add oniguruma as a dependenc
Date: Tue, 23 Feb 2016 21:45:53 +0000
Message-ID: <13398.patch.ddf73df209b6@nixpkgs.nixlore.dev>
In-Reply-To: <13398@nixpkgs.nixlore.dev>
References: <13398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13398/commits/ddf73df209b6e66053a87c374ef2bca3fb333229
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was failing to build.
---
 pkgs/development/libraries/slang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/slang/default.nix b/pkgs/development/libraries/slang/default.nix
index bf1f38fbb83d..3c398393bd72 100644
--- a/pkgs/development/libraries/slang/default.nix
+++ b/pkgs/development/libraries/slang/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses, pcre, libpng, zlib, readline }:
+{ stdenv, fetchurl, ncurses, pcre, libpng, zlib, readline, oniguruma }:
 
 stdenv.mkDerivation rec {
   name = "slang-2.3.0";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sed -i -e "s|/bin/ln|ln|" src/Makefile.in
   '';
   configureFlags = "--with-png=${libpng} --with-z=${zlib} --with-pcre=${pcre} --with-readline=${readline}";
-  buildInputs = [ncurses pcre libpng zlib readline];
+  buildInputs = [ncurses pcre libpng zlib readline oniguruma];
 
   meta = {
     description = "A multi-platform programmer's library designed to allow a developer to create robust software";
