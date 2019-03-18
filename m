From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olive-editor: unstable-2019-03-18 -> 0.0.1
Date: Mon, 18 Mar 2019 18:14:59 +0000
Message-ID: <57867.patch.30b46d0f8dc1@nixpkgs.nixlore.dev>
In-Reply-To: <57867@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867/commits/30b46d0f8dc113c0d564609ccce044ab3205ae89
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tagged a first alpha release
+ frei0r is now available on Darwin
---
 pkgs/applications/video/olive-editor/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index 72d13762082f..15db28b05e46 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -2,16 +2,15 @@
   qtbase, qtmultimedia, frei0r, opencolorio, hicolor-icon-theme, ffmpeg-full,
   CoreFoundation  }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "olive-editor";
-
-  version = "unstable-2019-03-18";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "olive-editor";
     repo = "olive";
-    rev = "d153e4d7471122987098087a203323003ae8a128";
-    sha256 = "1gxpz6jg6dqjmvqkk0m9g4pz30lklwx51d73gka404a3w1j5wna6";
+    rev = version;
+    sha256 = "191nk4c35gys4iypykcidn6h27c3sbjfy117q7h9h1qilz2wm94z";
   };
 
   nativeBuildInputs = [ 
@@ -22,13 +21,13 @@ stdenv.mkDerivation {
 
   buildInputs = [
     ffmpeg-full
+    frei0r
     opencolorio
     qtbase
     qtmultimedia
     qtmultimedia.dev
     hicolor-icon-theme
-  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation
-    ++ stdenv.lib.optional stdenv.isLinux frei0r;
+  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;
 
   meta = with stdenv.lib; {
     description = "Professional open-source NLE video editor";
