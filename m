From: "Dmitry Kudriavtsev" <dmitry@castus.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vvvvvv: fix packaging issues
Date: Sun, 02 Feb 2020 03:28:33 +0000
Message-ID: <79068.patch.514a302e64db@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068/commits/514a302e64dbc30e700916502c132ce0eecd6a46
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changed version to be a date instead of a fragment of the commit id
- quoted homepage url
- if user does not own the full game, build the redistributable "make
  and play version" instead
- using sourceRoot instead of manually changing directory
---
 pkgs/games/vvvvvv/default.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
index 408094462f2e..9f73d3092ed8 100644
--- a/pkgs/games/vvvvvv/default.nix
+++ b/pkgs/games/vvvvvv/default.nix
@@ -4,6 +4,7 @@
 
 let
   dataZip = if fullGame then requireFile {
+    # the data file for the full game
     name = "data.zip";
     sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
     message = ''
@@ -14,12 +15,16 @@ let
       nix-prefetch-url file://\$PWD/data.zip
     '';
   } else fetchurl {
+    # the data file for the free Make and Play edition
     url = https://thelettervsixtim.es/makeandplay/data.zip;
     sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
   };
+
+  # if the user does not own the full game, build the Make and Play edition
+  flags = if fullGame then [] else [ "-DMAKEANDPLAY" ];
 in stdenv.mkDerivation rec {
   pname = "vvvvvv";
-  version = "2.3-git-2a514b2";
+  version = "2.3-git-2020-01-22";
 
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
@@ -28,26 +33,27 @@ in stdenv.mkDerivation rec {
     sha256 = "1bq7kj33pw1dwsgh0s0pqayfyhpnbvpgw2c1w9scpl5l0hkhg44p";
   };
 
+  CFLAGS = flags;
+  CXXFLAGS = flags;
+
   nativeBuildInputs = [ cmake ninja ];
   buildInputs = [ SDL2 SDL2_mixer ];
 
-  preConfigure = ''
-    cd desktop_version
-  '';
+  sourceRoot = "source/desktop_version";
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp -t $out/bin VVVVVV
-    cp ${dataZip} $out/bin/data.zip
+    install -d $out/bin
+    install -t $out/bin VVVVVV
+    install -T ${dataZip} $out/bin/data.zip
   '';
 
   meta = with stdenv.lib; {
-    description = "A platform game based on flipping gravity";
+    description = "A retro-styled platform game";
     longDescription = ''
       VVVVVV is a platform game all about exploring one simple mechanical
       idea - what if you reversed gravity instead of jumping? 
     '';
-    homepage = https://thelettervsixtim.es;
+    homepage = "https://thelettervsixtim.es";
     license = licenses.unfree;
     maintainers = [ maintainers.dkudriavtsev ];
     platforms = platforms.all;
