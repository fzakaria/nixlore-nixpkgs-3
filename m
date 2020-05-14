From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] zdoom: replace p7zip with unar
Date: Thu, 14 May 2020 18:56:11 +0000
Message-ID: <87837.patch.4f7691036c2e@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/4f7691036c2e1ff3a9cc8f6b032f6cb7b64ee28f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libarchive can't handle this `.7z` file:

    zdoom> unpacking sources
    zdoom> tools/re2c/CHANGELOG: Lzma library error: Invalid options
    zdoom> bsdtar: Error exit delayed from previous errors.
---
 pkgs/games/zdoom/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/zdoom/default.nix b/pkgs/games/zdoom/default.nix
index 646021eb2fcc..494c75ba92ef 100644
--- a/pkgs/games/zdoom/default.nix
+++ b/pkgs/games/zdoom/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, p7zip, cmake
+{ stdenv, fetchurl, unar, cmake
 , SDL2, openal, fluidsynth, soundfont-fluid, bzip2, zlib, libjpeg, game-music-emu
 , libsndfile, mpg123 }:
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "0453fqrh9l00xwphfxni5qkf9y134n3s1mr1dvi5cbkxcva7j8bq";
   };
 
-  nativeBuildInputs = [ p7zip cmake ];
+  nativeBuildInputs = [ cmake ];
   buildInputs = [
     SDL2 openal fluidsynth bzip2 zlib libjpeg game-music-emu libsndfile mpg123
   ];
@@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_LINK = [ "-lopenal" "-lfluidsynth" ];
 
+  unpackPhase = ''
+    ${unar}/bin/unar -no-directory ${src}
+  '';
+
   preConfigure = ''
     sed -i \
       -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
