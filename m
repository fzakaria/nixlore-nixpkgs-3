From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vokoscreen: use qt5's mkDerivation
Date: Fri, 02 Aug 2019 13:19:45 +0000
Message-ID: <65788.patch.0a54b3eeb095@nixpkgs.nixlore.dev>
In-Reply-To: <65788@nixpkgs.nixlore.dev>
References: <65788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65788/commits/0a54b3eeb095b9b56795b7b96393111dd25ef7e4
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vokoscreen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vokoscreen/default.nix b/pkgs/applications/video/vokoscreen/default.nix
index e609c1cd3395..a38a9056c85c 100644
--- a/pkgs/applications/video/vokoscreen/default.nix
+++ b/pkgs/applications/video/vokoscreen/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchFromGitHub
+{ stdenv, fetchFromGitHub, mkDerivation
 , pkgconfig, qtbase, qttools, qmake, qtmultimedia, qtx11extras, alsaLib, libv4l, libXrandr
 , ffmpeg
 }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
 
   pname = "vokoscreen";
   version = "2.5.8-beta";
