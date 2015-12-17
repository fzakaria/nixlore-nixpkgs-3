From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 1.0-beta9 -> 1.4.2
Date: Thu, 17 Dec 2015 09:30:33 +0000
Message-ID: <11775.patch.d6f631f52b93@nixpkgs.nixlore.dev>
In-Reply-To: <11775@nixpkgs.nixlore.dev>
References: <11775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11775/commits/d6f631f52b939e371ab87fe442d0121e851e54bc
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 6f5c5a1a55d2..aded5b1cddfa 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -1,24 +1,26 @@
-{ stdenv, lib, fetchurl }:
+{ stdenv, lib, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   name = "iosevka-${version}";
-  version = "1.0-beta9";
-  src = fetchurl {
-    url = "https://github.com/be5invis/Iosevka/releases/download/${version}/${name}.tar.bz2";
-    sha256 = "1vw34zh8nh6s2dpyw3a1q44wkgrsin1a8b0vnk7hms8s8fw65734";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner  = "be5invis";
+    repo   = "Iosevka";
+    rev    = "v${version}";
+    sha256 = "1h1lmvjpjk0238bhdhnv2c149s98qpbndc8rxzlk6bhmxcy6rwsk";
   };
-  unpackPhase = ''
-    tar xf "$src"
-  '';
+
   installPhase = ''
     fontdir=$out/share/fonts/iosevka
 
     mkdir -p $fontdir
     cp -v iosevka-* $fontdir
   '';
-  buildInputs = [ ];
+
   meta = with lib; {
     homepage = "http://be5invis.github.io/Iosevka/";
+    downloadPage = "https://github.com/be5invis/Iosevka/releases";
     description = ''
       Slender monospace sans-serif and slab-serif typeface inspired by Pragmata
       Pro, M+ and PF DIN Mono, designed to be the ideal font for programming.
