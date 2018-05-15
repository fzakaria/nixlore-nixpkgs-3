From: "Notkea" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Fix tworkingdir test
Date: Tue, 15 May 2018 16:15:01 +0000
Message-ID: <40556.patch.185da86e303d@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556/commits/185da86e303d2ecdf3aec0fb9fa9c0870e08f6f2
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index a167d2192c03..dd5c5fd9b414 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -1,6 +1,6 @@
 # based on https://github.com/nim-lang/Nim/blob/v0.18.0/.travis.yml
 
-{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite, boehmgc, sfml, tzdata }:
+{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite, boehmgc, sfml, tzdata, coreutils }:
 
 stdenv.mkDerivation rec {
   name = "nim-${version}";
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   #    as part of building it, so it cannot be read-only
 
   buildInputs = [
-    makeWrapper nodejs tzdata
+    makeWrapper nodejs tzdata coreutils
     openssl pcre readline sqlite boehmgc sfml
   ];
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace ./tests/async/tioselectors.nim --replace "/bin/sleep" "sleep"
-    substituteInPlace ./tests/osproc/tworkingdir.nim --replace "/usr/bin/" "/run/current-system/sw/bin/"
+    substituteInPlace ./tests/osproc/tworkingdir.nim --replace "/usr/bin" "${coreutils}/bin"
     substituteInPlace ./tests/stdlib/ttimes.nim --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
