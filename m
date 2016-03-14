From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroku: FIX for node not found https://github.com/NixOS/nixpkgs/issues/10298
Date: Mon, 14 Mar 2016 10:54:34 +0000
Message-ID: <13914.patch.918ed0b8345c@nixpkgs.nixlore.dev>
In-Reply-To: <13914@nixpkgs.nixlore.dev>
References: <13914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13914/commits/918ed0b8345cad114d0f9b4fb44cd1fb99084639
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index f41ad639e45b..d3e115708cc2 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, postgresql, ruby }:
+{ stdenv, fetchurl, postgresql, ruby, makeWrapper, nodejs-5_x }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
@@ -20,7 +20,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     cp -R * $out/
+    wrapProgram $out/bin/heroku --set HEROKU_NODE_PATH ${nodejs-5_x}/bin/node
   '';
 
-  buildInputs = [ ruby postgresql ];
+  buildInputs = [ ruby postgresql makeWrapper ];
 }
