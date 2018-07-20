From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yaxg: replaced makeWrapper with wrapProgram
Date: Fri, 20 Jul 2018 23:01:06 +0000
Message-ID: <43866.patch.2779999b9f15@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866/commits/2779999b9f15f2712edb87388cfe87a646d2b60d
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/yaxg/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/yaxg/default.nix b/pkgs/tools/graphics/yaxg/default.nix
index ffc89d1eeb61..300492300b21 100644
--- a/pkgs/tools/graphics/yaxg/default.nix
+++ b/pkgs/tools/graphics/yaxg/default.nix
@@ -16,10 +16,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ maim slop ffmpeg byzanz libnotify xdpyinfo ];
 
   installPhase = ''
-    mkdir -p $out/bin/ $out/lib/yaxg/
-    cp yaxg $out/lib/yaxg/
-    chmod +x $out/lib/yaxg/yaxg
-    makeWrapper $out/lib/yaxg/yaxg $out/bin/yaxg --prefix PATH : ${
+    mkdir -p $out/bin/
+    mv yaxg $out/bin/
+    chmod +x $out/bin/yaxg
+    wrapProgram $out/bin/yaxg --prefix PATH : ${
       stdenv.lib.makeBinPath [ maim slop ffmpeg byzanz libnotify xdpyinfo ]}
   '';
 
