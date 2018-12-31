From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Removed inkscape from dependencies
Date: Mon, 31 Dec 2018 14:54:11 +0000
Message-ID: <53126.patch.a71b66fc4c4e@nixpkgs.nixlore.dev>
In-Reply-To: <53126@nixpkgs.nixlore.dev>
References: <53126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53126/commits/a71b66fc4c4ed05412b95516ebf7341d4d54fb50
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index d3cf4a1fc465..c0162ae729f0 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -10,13 +10,13 @@
 , freeimage
 , fetchFromGitHub
 , hicolor-icon-theme
-, inkscape
 , libmediainfo
 , libraw
 , libsodium
 , libtool
 , libuv
 , libzen
+, lsb-release
 , makeDesktopItem
 , pkgconfig
 , qt5
@@ -51,8 +51,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ 
     doxygen
-    inkscape
     libsodium
+    lsb-release
     qt5.qmake
     qt5.qttools
     swig
