From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/50] gnuradio.plugins.gsm: expect wrapping in gnuradio's wrapper
Date: Sun, 05 Apr 2020 21:49:21 +0000
Message-ID: <84401.patch.46d8ef3f6120@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/46d8ef3f6120b36b57ee05fb6bdd395143b8c602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/gsm.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/gsm.nix b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
index 9989397a5628..f5dbad79e2c4 100644
--- a/pkgs/applications/radio/gnuradio/plugins/gsm.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
@@ -4,7 +4,6 @@
 , pkgconfig
 , boost
 , gnuradio
-, makeWrapper
 , cppunit
 , libosmocore
 , gr-osmosdr
@@ -34,7 +33,6 @@ stdenv.mkDerivation {
     cmake
     boost
     gnuradio
-    makeWrapper
     cppunit
     libosmocore
     gr-osmosdr
@@ -45,12 +43,6 @@ stdenv.mkDerivation {
     ]
   ;
 
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:${gr-osmosdr}/lib/${python.libPrefix}/site-packages:$(toPythonPath "$out")
-    done
-  '';
-
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
