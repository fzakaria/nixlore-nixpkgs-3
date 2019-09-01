From: "Hans-Christian Esperer" <hc@hcesperer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commandergenius 2.3.3 -> 2.3.5
Date: Sun, 01 Sep 2019 14:32:48 +0000
Message-ID: <67887.patch.0dbad02e4534@nixpkgs.nixlore.dev>
In-Reply-To: <67887@nixpkgs.nixlore.dev>
References: <67887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67887/commits/0dbad02e4534f674264dc2156da8a479b104c0c0
X-GitHub-Login: hce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/commandergenius/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/commandergenius/default.nix b/pkgs/games/commandergenius/default.nix
index 56164cfc017f..825cdb45502e 100644
--- a/pkgs/games/commandergenius/default.nix
+++ b/pkgs/games/commandergenius/default.nix
@@ -1,19 +1,19 @@
-{ stdenv, fetchFromGitLab, SDL2, SDL2_image, pkgconfig
+{ stdenv, fetchFromGitLab, SDL2, SDL2_image, SDL2_ttf, pkgconfig
 , libvorbis, libGL, boost, cmake, zlib, curl, SDL2_mixer, python3
 }:
 
 stdenv.mkDerivation rec {
   pname = "commandergenius";
-  version = "2.3.3";
+  version = "2.3.5";
 
   src = fetchFromGitLab {
     owner = "Dringgstein";
     repo = "Commander-Genius";
     rev = "v${version}";
-    sha256 = "04nb23wwvc3yywz3cr6gvn02fa7psfs22ssg4wk12s08z1azvz3h";
+    sha256 = "0z8w73qcqb3nbpmh0jcfmac4zxrs41pdsnrbhhlvaawhsl1124yn";
   };
 
-  buildInputs = [ SDL2 SDL2_image SDL2_mixer libGL boost libvorbis zlib curl python3 ];
+  buildInputs = [ SDL2 SDL2_image SDL2_ttf SDL2_mixer libGL boost libvorbis zlib curl python3 ];
 
   preConfigure = ''
     export cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_PREFIX=$out -DSHAREDIR=$out/share"
