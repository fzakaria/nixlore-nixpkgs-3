From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Use makeWrapper
Date: Mon, 27 Aug 2012 09:01:25 +0000
Message-ID: <117.patch.aed5c366944b@nixpkgs.nixlore.dev>
In-Reply-To: <117@nixpkgs.nixlore.dev>
References: <117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117/commits/aed5c366944b98624411c5551f2d43becafdf44d
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plowshare/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
index 0e7d688670fc..b29d4300e71f 100644
--- a/pkgs/tools/misc/plowshare/default.nix
+++ b/pkgs/tools/misc/plowshare/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, bash }:
+{ stdenv, fetchurl, makeWrapper, curl }:
 
 let
 
@@ -13,13 +13,16 @@ in stdenv.mkDerivation {
     sha256 = "0clryfssaa4rjvsy760p51ppq1275lwvhm9jh3g4mi973xv4n8si";
   };
 
-  phases = [ "unpackPhase" "installPhase" "postInstallPhase" ];
+  buildInputs = [ makeWrapper curl ];
 
-  installPhase = ''make PREFIX="$out" install'';
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
-  postInstallPhase = ''
-    find "$out" -name "*.sh" -exec \
-        sed -i "s@#!/bin/bash@#!${bash}/bin/bash@" '{}' \;
+  installPhase = ''
+    make PREFIX="$out" install
+
+    for fn in plow{del,down,list,up}; do
+      wrapProgram "$out/bin/$fn" --prefix PATH
+    done
   '';
 
   meta = {
