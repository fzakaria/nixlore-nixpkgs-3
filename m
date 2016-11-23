From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] neo4j: add more paths to wrapper
Date: Wed, 23 Nov 2016 17:17:21 +0000
Message-ID: <20659.patch.0bb821901f87@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/0bb821901f87f012cf79875d174c449ae6fd1f34
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index 20a07ed47ad3..29af265b2138 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, jre, which, gnused, gawk, bashCompletion }:
+{ stdenv, fetchurl, makeWrapper, coreutils, jre, which, gnused, gawk, bashCompletion, gnugrep }:
 
 with stdenv.lib;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/share/neo4j/bin/neo4j \
         --replace compgen ${bashCompletion}/share/bash-completion/completions/compgen
     makeWrapper "$out/share/neo4j/bin/neo4j" "$out/bin/neo4j" \
-        --prefix PATH : "${stdenv.lib.makeBinPath [ jre which gnused gawk ]}"
+        --prefix PATH : "${stdenv.lib.makeBinPath [ coreutils jre which gnused gawk gnugrep ]}"
     makeWrapper "$out/share/neo4j/bin/neo4j-shell" "$out/bin/neo4j-shell" \
         --prefix PATH : "${stdenv.lib.makeBinPath [ jre which gnused gawk ]}"
   '';
