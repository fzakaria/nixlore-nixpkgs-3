From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] CharacterCompressor 0.2 -> 0.3
Date: Sat, 23 Jul 2016 19:42:25 +0000
Message-ID: <17215.patch.29fc4d1d0c1f@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215/commits/29fc4d1d0c1fb993874c6ad5575b51613861b6ca
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/CharacterCompressor/default.nix          | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/CharacterCompressor/default.nix b/pkgs/applications/audio/CharacterCompressor/default.nix
index 5c28de3c60a7..8e50a6f1744d 100644
--- a/pkgs/applications/audio/CharacterCompressor/default.nix
+++ b/pkgs/applications/audio/CharacterCompressor/default.nix
@@ -1,27 +1,31 @@
 { stdenv, fetchFromGitHub, faust2jaqt, faust2lv2gui }:
 stdenv.mkDerivation rec {
   name = "CharacterCompressor-${version}";
-  version = "0.2";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "magnetophon";
     repo = "CharacterCompressor";
-    rev = "v${version}";
-    sha256 = "0fvi8m4nshcxypn4jgxhnh7pxp68wshhav3k8wn3il7qpw71pdxi";
+    rev = "V${version}";
+    sha256 = "0ci27v5k10prsmcd0g6q5vhr31mz8hsmrsdk436vfbcv3s108rcc";
   };
 
   buildInputs = [ faust2jaqt faust2lv2gui ];
 
   buildPhase = ''
-    faust2jaqt -t 99999 CharacterCompressor.dsp
-    faust2lv2 -gui -t 99999 CharacterCompressor.dsp
+    faust2jaqt -vec -time -t 99999 CharacterCompressor.dsp
+    faust2lv2 -vec -time -gui -t 99999 CharacterCompressor.dsp
+    faust2jaqt -vec -time -t 99999 CharacterCompressorMono.dsp
+    faust2lv2 -vec -time -gui -t 99999 CharacterCompressorMono.dsp
   '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp CharacterCompressor $out/bin/
+    cp CharacterCompressorMono $out/bin/
     mkdir -p $out/lib/lv2
     cp -r CharacterCompressor.lv2/ $out/lib/lv2
+    cp -r CharacterCompressorMono.lv2/ $out/lib/lv2
   '';
 
   meta = {
