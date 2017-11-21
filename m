From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] migmix: make it a fixed-output derivation
Date: Tue, 21 Nov 2017 11:27:45 +0000
Message-ID: <31890.patch.759c815c2220@nixpkgs.nixlore.dev>
In-Reply-To: <31890@nixpkgs.nixlore.dev>
References: <31890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31890/commits/759c815c22207687a5072156946a1e2e4d716f47
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we do not need to rebuild it for every platform and on mass-rebuilds.
Also it speedup evaluation.
---
 pkgs/data/fonts/migmix/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/migmix/default.nix b/pkgs/data/fonts/migmix/default.nix
index 7a1511f87065..14b08e140ea8 100644
--- a/pkgs/data/fonts/migmix/default.nix
+++ b/pkgs/data/fonts/migmix/default.nix
@@ -23,18 +23,22 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  phases = [ "installPhase" ];
+  unpackPhase = ":";
 
   installPhase = ''
     mkdir -p $out/share/fonts/truetype/migmix
-    find ${toString srcs} -name '*.ttf' | xargs -I % cp % $out/share/fonts/truetype/migmix
+    find $srcs -name '*.ttf' | xargs install -m644 --target $out/share/fonts/truetype/migmix
   '';
 
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "1fhh8wg6lxwrnsg9rl4ihffl0bsp1wqa5gps9fx60kr6j9wpvmbg";
+
   meta = with stdenv.lib; {
     description = "A high-quality Japanese font based on M+ fonts and IPA fonts";
     homepage = http://mix-mplus-ipa.osdn.jp/migmix;
-    license = stdenv.lib.licenses.ipa;
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.ipa;
+    platforms = platforms.unix;
     maintainers = [ maintainers.mikoim ];
   };
 }
