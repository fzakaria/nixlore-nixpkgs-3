From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/50] gnuradio: disable setup hook and shebangs patching
Date: Sun, 05 Apr 2020 21:48:57 +0000
Message-ID: <84401.patch.12ddd1a94ad3@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/12ddd1a94ad385620f74d2cb6426c870edaa2d7a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of this should go to the wrapper.
---
 pkgs/applications/radio/gnuradio/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 3256ec6f1dbb..41c680785e96 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -1,7 +1,5 @@
 { stdenv
 , fetchFromGitHub
-, makeWrapper
-, writeText
 # Dependencies documented @ https://www.gnuradio.org/doc/doxygen-3.7/build_guide.html
 # => core dependencies
 , cmake
@@ -118,7 +116,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  setupHook = ./setup-hook.sh;
+  doCheck = true;
 
   # Framework path needed for qwt6_qt4 but not qwt5
   cmakeFlags = [
@@ -153,6 +151,9 @@ stdenv.mkDerivation rec {
     # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
   ;
 
+  # patching is done at the wrapper
+  dontPatchShebangs = true;
+
   meta = with stdenv.lib; {
     description = "Software Defined Radio (SDR) software";
     longDescription = ''
