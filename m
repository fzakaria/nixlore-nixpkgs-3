From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] gnuradio.plugins.osmosdr: expect wrapping in gnuradio's wrapper
Date: Sun, 05 Apr 2020 21:49:08 +0000
Message-ID: <84401.patch.d5c1fbed7962@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/d5c1fbed7962d2599ce59182c9ddade153c0a726
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/osmosdr.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
index c0b904bf2783..f31f7ad0c13e 100644
--- a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
@@ -2,7 +2,6 @@
 , fetchgit
 , cmake
 , pkgconfig
-, makeWrapper
 , boost
 , pythonSupport ? true
 , python
@@ -60,12 +59,6 @@ stdenv.mkDerivation rec {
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
