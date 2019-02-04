From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fortune: 1.99.1 -> 2.6.2
Date: Mon, 04 Feb 2019 06:38:54 +0000
Message-ID: <55171.patch.63878ce00554@nixpkgs.nixlore.dev>
In-Reply-To: <55171@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171/commits/63878ce00554e1e40ae51cf6fcbbcea54b3f59da
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply version variable into src
Remove build flag in preBuild which is not needed.
---
 pkgs/tools/misc/fortune/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 27574d074121..45d27e7b7c82 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -2,7 +2,7 @@
 
 let srcs = {
       fortune = fetchurl {
-        url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-2.6.2.tar.gz;
+        url = "https://github.com/shlomif/fortune-mod/archive/fortune-mod-${version}.tar.gz";
         sha256 = "89223bb649ea62b030527f181539182d6a17a1a43b0cc499a52732b839f7b691";
       };
       shlomifCommon = fetchurl {
@@ -27,10 +27,6 @@ stdenv.mkDerivation {
     cp ${srcs.shlomifCommon} cmake/Shlomif_Common.cmake
   '';
 
-  preBuild = ''
-    makeFlagsArray=("CC=$CC" "REGEXDEFS=-DHAVE_REGEX_H -DPOSIX_REGEX" "LDFLAGS=")
-  '';
-
   postInstall = ''
     mv $out/games/fortune $out/bin/fortune
     rm -r $out/games
