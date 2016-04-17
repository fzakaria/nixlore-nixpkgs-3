From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] awesomebump: move to qmakeHook
Date: Sun, 17 Apr 2016 00:18:24 +0000
Message-ID: <14770.patch.b0c5221ce3bd@nixpkgs.nixlore.dev>
In-Reply-To: <14770@nixpkgs.nixlore.dev>
References: <14770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14770/commits/b0c5221ce3bd0196f17d57e70e9f3205fb0c6c3e
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/awesomebump/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
index c71b1f9335b4..b89e18ed148c 100644
--- a/pkgs/applications/graphics/awesomebump/default.nix
+++ b/pkgs/applications/graphics/awesomebump/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, qtbase, makeWrapper }:
+{ lib, stdenv, fetchurl, qtbase, qmakeHook, makeWrapper }:
 
 stdenv.mkDerivation {
   name = "awesomebump-4.0";
@@ -10,9 +10,7 @@ stdenv.mkDerivation {
 
   setSourceRoot = "sourceRoot=$(echo */Sources)";
 
-  buildInputs = [ qtbase makeWrapper ];
-
-  preBuild = "qmake";
+  buildInputs = [ qtbase qmakeHook makeWrapper ];
 
   enableParallelBuilding = true;
 
