From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capitaine-cursors: 3 -> 4
Date: Sat, 07 Mar 2020 17:29:27 +0000
Message-ID: <81995.patch.7a07e72188f9@nixpkgs.nixlore.dev>
In-Reply-To: <81995@nixpkgs.nixlore.dev>
References: <81995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81995/commits/7a07e72188f93e885e21a321c9664662af68db0e
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/capitaine-cursors/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/icons/capitaine-cursors/default.nix b/pkgs/data/icons/capitaine-cursors/default.nix
index 46d6c1a731ec..d842e4d0a42a 100644
--- a/pkgs/data/icons/capitaine-cursors/default.nix
+++ b/pkgs/data/icons/capitaine-cursors/default.nix
@@ -1,35 +1,38 @@
 { stdenv, fetchFromGitHub
-, inkscape, xcursorgen }:
+, bc, inkscape, xcursorgen }:
 
 stdenv.mkDerivation rec {
   pname = "capitaine-cursors";
-  version = "3";
+  version = "4";
 
   src = fetchFromGitHub {
     owner = "keeferrourke";
     repo = pname;
     rev = "r${version}";
-    sha256 = "0pnfbmrn9nv8pryv6cbjcq5hl9366hzvz1kd8vsdkgb2nlfv5gdv";
+    sha256 = "0652ydy73x29z7wc6ccyqihmfg4bk0ksl7yryycln6c7i0iqfmc9";
   };
 
   postPatch = ''
     patchShebangs .
   '';
 
-  buildInputs  =[
+  buildInputs = [
+    bc
     inkscape
     xcursorgen
   ];
 
   buildPhase = ''
-    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/emojione/default.nix#L16
-    HOME="$NIX_BUILD_ROOT" ./build.sh
+    # Shut up inkscape's warnings
+    export HOME="$NIX_BUILD_ROOT"
+
+    ./build.sh --max-dpi xxxhd --type dark --platform unix
+    ./build.sh --max-dpi xxxhd --type light --platform unix
   '';
 
   installPhase = ''
     install -dm 0755 $out/share/icons
     cp -pr dist $out/share/icons/capitaine-cursors
-    cp -pr dist-white $out/share/icons/capitaine-cursors-white
   '';
 
   meta = with stdenv.lib; {
