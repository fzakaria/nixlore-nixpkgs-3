From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] connman: remove unneeded hooks
Date: Sat, 22 Feb 2020 17:21:21 +0000
Message-ID: <80812.patch.184d7412923f@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812/commits/184d7412923fa438e27ede97a6f840714248650f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/connman/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
index fde73fa9aa38..6c96c3448388 100644
--- a/pkgs/tools/networking/connman/default.nix
+++ b/pkgs/tools/networking/connman/default.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    export PPPD=${ppp}/sbin/pppd
     sed -i "s/\/usr\/bin\/file/file/g" ./configure
   '';
 
@@ -71,10 +70,6 @@ stdenv.mkDerivation rec {
     "--enable-iwd"
   ];
 
-  postInstall = ''
-    cp ./client/connmanctl $out/sbin/connmanctl
-  '';
-
   meta = with stdenv.lib; {
     description = "A daemon for managing internet connections";
     homepage = https://01.org/connman;
