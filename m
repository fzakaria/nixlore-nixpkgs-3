From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/50] gnuradio.plugins.nacl: expect wrapping in gnuradio's wrapper
Date: Sun, 05 Apr 2020 21:49:24 +0000
Message-ID: <84401.patch.e0526e347208@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/e0526e347208734caa3786872892872fa7c8f60e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/nacl.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/nacl.nix b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
index 28a3ca958e4c..2eae250340f1 100644
--- a/pkgs/applications/radio/gnuradio/plugins/nacl.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
@@ -5,7 +5,6 @@
 , boost
 , gnuradio
 , uhd
-, makeWrapper
 , libsodium
 , cppunit
 , pythonSupport ? true
@@ -34,7 +33,6 @@ stdenv.mkDerivation {
     boost
     gnuradio
     uhd
-    makeWrapper
     libsodium
     cppunit
   ] 
@@ -44,12 +42,6 @@ stdenv.mkDerivation {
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
