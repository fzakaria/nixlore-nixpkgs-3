From: "Notkea" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add missing dependencies for Nim 0.18.0
Date: Tue, 15 May 2018 16:14:59 +0000
Message-ID: <40556.patch.b19acf137649@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556/commits/b19acf137649154c9ffab2c2ee985948afa821ed
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved GC and SFML-related test failures.
Attempting to download nimble packages.
---
 pkgs/development/compilers/nim/default.nix | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 6fdc84b0e3ab..c3285334ac23 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite }:
+{ stdenv, lib, fetchurl, makeWrapper, nodejs, openssl, pcre, readline, sqlite, boehmgc, sfml }:
 
 stdenv.mkDerivation rec {
   name = "nim-${version}";
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     "-lpcre"
     "-lreadline"
     "-lsqlite3"
+    "-lgc"
+#    "-lsfml-graphics"
+#    "-lsfml-window"
+#    "-lsfml-system"
   ];
 
   # 1. nodejs is only needed for tests
@@ -25,12 +29,12 @@ stdenv.mkDerivation rec {
   #    used for bootstrapping, but koch insists on moving the nim compiler around
   #    as part of building it, so it cannot be read-only
 
-  buildInputs  = [
+  buildInputs = [
     makeWrapper nodejs
-    openssl pcre readline sqlite
+    openssl pcre readline sqlite boehmgc sfml
   ];
 
-  buildPhase   = ''
+  buildPhase = ''
     sh build.sh
     ./bin/nim c koch
     ./koch boot  -d:release \
@@ -48,7 +52,16 @@ stdenv.mkDerivation rec {
       --suffix PATH : ${lib.makeBinPath [ stdenv.cc ]}
   '';
 
-  checkPhase = "./koch tests";
+  postPatch = ''
+    substituteInPlace ./tests/async/tioselectors.nim --replace "/bin/sleep" "sleep"
+    substituteInPlace ./tests/osproc/tworkingdir.nim --replace "/usr/bin/" "/run/current-system/sw/bin/"
+  '';
+
+  checkPhase = ''
+    ./bin/nimble --nimbleDir:./nimbledir --accept --verbose install zip opengl sdl1 jester@#head niminst
+    echo "nimblepath=\"./nimbledir/pkgs/\" >> ./config/nim.cfg
+    ./koch tests
+  '';
 
   meta = with stdenv.lib; {
     description = "Statically typed, imperative programming language";
