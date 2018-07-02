From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/69] meguca: Disable building C++ client for Darwin
Date: Mon, 02 Jul 2018 21:58:36 +0000
Message-ID: <42887.patch.3bec94f2e1e7@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/3bec94f2e1e75c0d2bb08912ff7bc8c94fe9d779
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/meguca/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
index f8bad09e7117..67b2685262d8 100644
--- a/pkgs/servers/meguca/default.nix
+++ b/pkgs/servers/meguca/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, buildGoPackage, fetchgit, pkgconfig, cmake, libcxx, libcxxabi
-, ffmpeg-full, graphicsmagick, ghostscript, quicktemplate, go-bindata, easyjson
-, nodePackages, emscripten }:
+{ stdenv, buildGoPackage, fetchgit, pkgconfig, cmake, ffmpeg-full, ghostscript
+, graphicsmagick, quicktemplate, go-bindata, easyjson, nodePackages, emscripten }:
 
 buildGoPackage rec {
   name = "meguca-unstable-${version}";
@@ -22,7 +21,7 @@ buildGoPackage rec {
   buildInputs = [
     ffmpeg-full graphicsmagick ghostscript quicktemplate go-bindata easyjson
     emscripten
-  ] ++ stdenv.lib.optionals stdenv.isDarwin [ libcxx libcxxabi ];
+  ];
 
   buildPhase = ''
     export HOME=$PWD
@@ -32,8 +31,10 @@ buildGoPackage rec {
     sed -i "/npm install --progress false --depth 0/d" Makefile
     make generate_clean
     go generate meguca/...
-    go build -p $NIX_BUILD_CORES meguca
-    make -j $NIX_BUILD_CORES client wasm
+    go build -v -p $NIX_BUILD_CORES meguca
+    make -j $NIX_BUILD_CORES client
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
+    make -j $NIX_BUILD_CORES wasm
   '';
 
   installPhase = ''
