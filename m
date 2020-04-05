From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/50] gnuradio.plugins.ais: expect wrapping in gnuradio's wrapper
Date: Sun, 05 Apr 2020 21:49:17 +0000
Message-ID: <84401.patch.470a16e573f0@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/470a16e573f0406afef3d514d7d3a7545f4e40dd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/ais.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/ais.nix b/pkgs/applications/radio/gnuradio/plugins/ais.nix
index a3313dbfe0c9..e495de27790f 100644
--- a/pkgs/applications/radio/gnuradio/plugins/ais.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/ais.nix
@@ -4,7 +4,6 @@
 , pkgconfig
 , boost
 , gnuradio
-, makeWrapper
 , cppunit
 , gr-osmosdr
 , pythonSupport ? true
@@ -35,7 +34,6 @@ stdenv.mkDerivation {
     cmake
     boost
     gnuradio
-    makeWrapper
     cppunit
     gr-osmosdr
   ]
@@ -45,12 +43,6 @@ stdenv.mkDerivation {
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
