From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] bloop: python -> python2
Date: Sat, 11 Jan 2020 23:13:09 +0000
Message-ID: <77535.patch.c8ad63634089@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/c8ad636340891ea619013f90695fa55b2e4d6318
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bloop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index ce656d4d78ff..fe39fee674ea 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, coursier, python, makeWrapper }:
+{ stdenv, lib, fetchurl, coursier, python2, makeWrapper }:
 
 let
   baseName = "bloop";
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     cp ${client} $out/bloop
     chmod +x $out/bloop
     makeWrapper $out/bloop $out/bin/bloop \
-      --prefix PATH : ${lib.makeBinPath [ python ]}
+      --prefix PATH : ${lib.makeBinPath [ python2 ]}
   '';
 
   meta = with stdenv.lib; {
