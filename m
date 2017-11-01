From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iwona: nitpicks
Date: Wed, 01 Nov 2017 00:41:29 +0000
Message-ID: <31067.patch.1264a3b29ddd@nixpkgs.nixlore.dev>
In-Reply-To: <31067@nixpkgs.nixlore.dev>
References: <31067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31067/commits/1264a3b29dddf1e93eda481ca08a45fc0d07d3ec
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iwona/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/iwona/default.nix b/pkgs/data/fonts/iwona/default.nix
index c6cbfa6b72af..3649aad99f43 100644
--- a/pkgs/data/fonts/iwona/default.nix
+++ b/pkgs/data/fonts/iwona/default.nix
@@ -5,13 +5,12 @@ stdenv.mkDerivation rec {
   version = "0_995";
 
   src = fetchzip {
-    url = "jmn.pl/pliki/Iwona-otf-${version}.zip";
+    url = "http://jmn.pl/pliki/Iwona-otf-${version}.zip";
     sha256 = "1wj5bxbxpz5a8p3rhw708cyjc0lgqji8g0iv6brmmbrrkpb3jq2s";
   };
 
   installPhase = ''
-    mkdir -p $out/share/fonts/opentype/
-    cp -v *.otf $out/share/fonts/opentype/
+    install -m 444 -D -t $out/share/fonts/opentype/ *.otf
   '';
 
   outputHashAlgo = "sha256";
