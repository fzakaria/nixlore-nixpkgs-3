From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/50] gnuradio.plugins.rds: expect wrapping in gnuradio's wrapper
Date: Sun, 05 Apr 2020 21:49:12 +0000
Message-ID: <84401.patch.bbb4a8ba6df7@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/bbb4a8ba6df77eb1f4ed1f28734ffb0d95423cf4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/rds.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/rds.nix b/pkgs/applications/radio/gnuradio/plugins/rds.nix
index 2d54cf05573c..a3d1259b01f0 100644
--- a/pkgs/applications/radio/gnuradio/plugins/rds.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/rds.nix
@@ -4,7 +4,6 @@
 , pkgconfig
 , boost
 , gnuradio
-, makeWrapper
 , pythonSupport ? true
 , python
 , swig
@@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
     cmake
     boost
     gnuradio
-    makeWrapper
   ]
     ++ stdenv.lib.optionals pythonSupport [
       python
@@ -47,12 +45,6 @@ stdenv.mkDerivation rec {
     ]
   ;
 
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
