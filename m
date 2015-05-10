From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio-osmosdr: add hackrf support
Date: Sun, 10 May 2015 15:44:42 +0000
Message-ID: <7790.patch.72a38fecc5f5@nixpkgs.nixlore.dev>
In-Reply-To: <7790@nixpkgs.nixlore.dev>
References: <7790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7790/commits/72a38fecc5f5f426233d23c5a9053a48cbf3544e
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pbcopy                                              | 0
 pkgs/applications/misc/gnuradio-osmosdr/default.nix | 4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)
 create mode 100644 pbcopy

diff --git a/pbcopy b/pbcopy
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/applications/misc/gnuradio-osmosdr/default.nix b/pkgs/applications/misc/gnuradio-osmosdr/default.nix
index ec48a9da92f1..360d98537ccf 100644
--- a/pkgs/applications/misc/gnuradio-osmosdr/default.nix
+++ b/pkgs/applications/misc/gnuradio-osmosdr/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchgit, cmake, pkgconfig, boost, gnuradio, rtl-sdr, uhd
-, makeWrapper
+, makeWrapper, hackrf
 , pythonSupport ? true, python, swig
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    cmake pkgconfig boost gnuradio rtl-sdr uhd makeWrapper
+    cmake pkgconfig boost gnuradio rtl-sdr uhd makeWrapper hackrf
   ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
 
   postInstall = ''
