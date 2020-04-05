From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/50] gnuradio.plugins.limesdr: format inputs and args
Date: Sun, 05 Apr 2020 21:49:25 +0000
Message-ID: <84401.patch.200dba1779b6@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/200dba1779b6dd98743b2ef14c084bda34ffb267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/gnuradio/plugins/limesdr.nix           | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
index 490caaaa7bea..a86eced6cdc1 100644
--- a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
@@ -1,5 +1,13 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, pythonSupport ? true, python, swig, limesuite
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkgconfig
+, boost
+, gnuradio
+, pythonSupport ? true
+, python
+, swig
+, limesuite
 } :
 
 assert pythonSupport -> python != null && swig != null;
@@ -24,7 +32,9 @@ in stdenv.mkDerivation {
   ] ++ stdenv.lib.optionals pythonSupport [ swig ];
 
   buildInputs = [
-    boost gnuradio limesuite
+    boost
+    gnuradio
+    limesuite
   ] ++ stdenv.lib.optionals pythonSupport [ python ];
 
 
