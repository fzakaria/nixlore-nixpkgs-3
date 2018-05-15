From: "Notkea" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Fix tzdata test
Date: Tue, 15 May 2018 16:15:00 +0000
Message-ID: <40556.patch.32b520140be7@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556/commits/32b520140be77f1e2370883b9ef4b8940e62ab42
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index c3285334ac23..a167d2192c03 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite, boehmgc, sfml }:
+# based on https://github.com/nim-lang/Nim/blob/v0.18.0/.travis.yml
+
+{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite, boehmgc, sfml, tzdata }:
 
 stdenv.mkDerivation rec {
   name = "nim-${version}";
@@ -19,9 +21,6 @@ stdenv.mkDerivation rec {
     "-lreadline"
     "-lsqlite3"
     "-lgc"
-#    "-lsfml-graphics"
-#    "-lsfml-window"
-#    "-lsfml-system"
   ];
 
   # 1. nodejs is only needed for tests
@@ -30,7 +29,7 @@ stdenv.mkDerivation rec {
   #    as part of building it, so it cannot be read-only
 
   buildInputs = [
-    makeWrapper nodejs
+    makeWrapper nodejs tzdata
     openssl pcre readline sqlite boehmgc sfml
   ];
 
@@ -55,6 +54,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace ./tests/async/tioselectors.nim --replace "/bin/sleep" "sleep"
     substituteInPlace ./tests/osproc/tworkingdir.nim --replace "/usr/bin/" "/run/current-system/sw/bin/"
+    substituteInPlace ./tests/stdlib/ttimes.nim --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
   checkPhase = ''
