From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: fix failing build
Date: Sat, 27 Aug 2016 04:48:13 +0000
Message-ID: <18028.patch.f0daeb575a05@nixpkgs.nixlore.dev>
In-Reply-To: <18028@nixpkgs.nixlore.dev>
References: <18028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18028/commits/f0daeb575a053ade51a44982e64f1d336431fbf3
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
index dc9df2fb8522..16a05607da38 100644
--- a/pkgs/applications/graphics/imv/default.nix
+++ b/pkgs/applications/graphics/imv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, SDL2, SDL2_ttf, freeimage }:
+{ stdenv, fetchgit, SDL2, SDL2_ttf, freeimage, fontconfig }:
 
 stdenv.mkDerivation rec {
   name = "imv-${version}";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0fhc944g7b61jrkd4wn1piq6dkpabsbxpm80pifx9dqmj16sf0pf";
   };
 
-  buildInputs = [ SDL2 SDL2_ttf freeimage ];
+  buildInputs = [ SDL2 SDL2_ttf freeimage fontconfig ];
 
   configurePhase = "substituteInPlace Makefile --replace /usr $out";
 
