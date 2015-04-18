From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Hedgewars version bump to 0.9.21.1
Date: Sat, 18 Apr 2015 13:54:05 +0000
Message-ID: <7445.patch.9ad563bbc92b@nixpkgs.nixlore.dev>
In-Reply-To: <7445@nixpkgs.nixlore.dev>
References: <7445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7445/commits/9ad563bbc92b171e768f35b617162dc5e8444e9b
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hedgewars/default.nix                 | 12 ++++++------
 .../hedgewars/fix-ghc-7.8-build-failure.diff     | 16 ----------------
 2 files changed, 6 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/games/hedgewars/fix-ghc-7.8-build-failure.diff

diff --git a/pkgs/games/hedgewars/default.nix b/pkgs/games/hedgewars/default.nix
index 3768375d6259..3fe47bfc61ff 100644
--- a/pkgs/games/hedgewars/default.nix
+++ b/pkgs/games/hedgewars/default.nix
@@ -1,24 +1,23 @@
+
 { SDL_image, SDL_ttf, SDL_net, fpc, qt4 , ghc, ffmpeg, freeglut, network, vector
 , stdenv, makeWrapper, fetchurl, cmake, pkgconfig, lua5_1, SDL, SDL_mixer
-, utf8String, bytestringShow, hslogger, random, dataenc, zlib, libpng, mesa
+, utf8String, bytestringShow, hslogger, random, dataenc, zlib, libpng, mesa, haskellPackages, physfs
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.9.20.5";
+  version = "0.9.21.1";
   name = "hedgewars-${version}";
   src = fetchurl {
     url = "http://download.gna.org/hedgewars/hedgewars-src-${version}.tar.bz2";
-    sha256 = "1k5dq14s9pshrqlz8vnix237bcapfif4k3rc4yj4cmwdx1pqkl56";
+    sha256 = "1y7k87594z13hy4krqbn7mq661ldsbzfsfgbsm85ag0js9c982jr";
   };
 
   buildInputs = [
     SDL_ttf SDL_net network vector utf8String bytestringShow hslogger random
     cmake pkgconfig lua5_1 SDL SDL_mixer SDL_image fpc qt4 ghc ffmpeg freeglut
-    dataenc makeWrapper
+    dataenc makeWrapper haskellPackages.SHA haskellPackages.entropy haskellPackages.zlib physfs
   ];
 
-  patches = [ ./fix-ghc-7.8-build-failure.diff ];
-
   preBuild = ''
     export NIX_LDFLAGS="$NIX_LDFLAGS -rpath ${SDL_image}/lib
                                      -rpath ${SDL_mixer}/lib
@@ -29,6 +28,7 @@ stdenv.mkDerivation rec {
                                      -rpath ${lua5_1}/lib
                                      -rpath ${mesa}/lib
                                      -rpath ${zlib}/lib
+                                     -rpath ${physfs}/lib
                                      "
   '';
 
diff --git a/pkgs/games/hedgewars/fix-ghc-7.8-build-failure.diff b/pkgs/games/hedgewars/fix-ghc-7.8-build-failure.diff
deleted file mode 100644
index 7974c6797fc5..000000000000
--- a/pkgs/games/hedgewars/fix-ghc-7.8-build-failure.diff
+++ /dev/null
@@ -1,16 +0,0 @@
-## fix-ghc-7.8-build-failure.diff [diff]
-diff --git a/gameServer/Actions.hs b/gameServer/Actions.hs
-index 2cebe4f..355ee26 100644
---- a/gameServer/Actions.hs
-+++ b/gameServer/Actions.hs
-@@ -562,7 +562,7 @@ processAction (AddClient cl) = do
-     si <- gets serverInfo
-     newClId <- io $ do
-         ci <- addClient rnc cl
--        _ <- Exception.mask (forkIO . clientRecvLoop (clientSocket cl) (coreChan si) (sendChan cl) ci)
-+        _ <- Exception.mask (\x -> forkIO $ clientRecvLoop (clientSocket cl) (coreChan si) (sendChan cl) ci x)
- 
-         infoM "Clients" (show ci ++ ": New client. Time: " ++ show (connectTime cl))
- 
-
-
