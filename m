From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] cassandra: python -> python2
Date: Sat, 11 Jan 2020 23:13:15 +0000
Message-ID: <77535.patch.2986de0bfa8a@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/2986de0bfa8a58dea660feedbc9357b51b1592fe
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index fd0a97d029d5..f081dec232db 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, makeWrapper, gawk, bash, getopt, procps
+{ stdenv, fetchurl, python2, makeWrapper, gawk, bash, getopt, procps
 , which, jre, version, sha256, coreutils, ...
 }:
 
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
       fi
     done
 
-    wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
+    wrapProgram $out/bin/cqlsh --prefix PATH : ${python2}/bin
     '';
 
   meta = with stdenv.lib; {
