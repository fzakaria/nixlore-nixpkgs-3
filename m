From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/83] sooperlooper: use wxGTK_3
Date: Thu, 12 Apr 2018 15:55:39 +0000
Message-ID: <38858.patch.dc7a693ba585@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/dc7a693ba585a2936e48b2d1d705af3f550fc27a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sooperlooper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sooperlooper/default.nix b/pkgs/applications/audio/sooperlooper/default.nix
index bf4d96c6fc4e..156a81324910 100644
--- a/pkgs/applications/audio/sooperlooper/default.nix
+++ b/pkgs/applications/audio/sooperlooper/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, liblo, libxml2, libjack2, libsndfile, wxGTK, libsigcxx
+{ stdenv, fetchFromGitHub, liblo, libxml2, libjack2, libsndfile, wxGTK_3, libsigcxx
 , libsamplerate, rubberband, pkgconfig, libtool, gettext, ncurses, which
 , autoreconfHook
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig which libtool ];
 
   buildInputs = [
-    liblo libxml2 libjack2 libsndfile wxGTK libsigcxx
+    liblo libxml2 libjack2 libsndfile wxGTK_3 libsigcxx
     libsamplerate rubberband gettext ncurses
   ];
 
