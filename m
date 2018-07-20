From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yaxg: Fixed version number and some formatting
Date: Fri, 20 Jul 2018 23:01:07 +0000
Message-ID: <43866.patch.eccd22245744@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866/commits/eccd222457446d72d008516ac6cb5eb37ac98d22
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/yaxg/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/yaxg/default.nix b/pkgs/tools/graphics/yaxg/default.nix
index 300492300b21..8fbc09a6d82b 100644
--- a/pkgs/tools/graphics/yaxg/default.nix
+++ b/pkgs/tools/graphics/yaxg/default.nix
@@ -3,7 +3,7 @@
 
 stdenv.mkDerivation rec {
   name = "yaxg-${version}";
-  version = "unstable-2018-07-20";
+  version = "unstable-2018-05-03";
 
   src = fetchFromGitHub {
     owner = "DanielFGray";
@@ -19,8 +19,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin/
     mv yaxg $out/bin/
     chmod +x $out/bin/yaxg
-    wrapProgram $out/bin/yaxg --prefix PATH : ${
-      stdenv.lib.makeBinPath [ maim slop ffmpeg byzanz libnotify xdpyinfo ]}
+    wrapProgram $out/bin/yaxg --prefix PATH : ${ stdenv.lib.makeBinPath [ maim slop ffmpeg byzanz libnotify xdpyinfo ]}
   '';
 
   meta = with stdenv.lib; {
