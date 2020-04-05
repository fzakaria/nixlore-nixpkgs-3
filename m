From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/50] gnuradio.plugins.nacl: format inputs and args
Date: Sun, 05 Apr 2020 21:49:22 +0000
Message-ID: <84401.patch.712f11844007@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/712f11844007291239e03128b28dea9f01568ec0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/gnuradio/plugins/nacl.nix           | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/nacl.nix b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
index e3d851e2e14a..fb9f7123fdbf 100644
--- a/pkgs/applications/radio/gnuradio/plugins/nacl.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
@@ -1,6 +1,16 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio, uhd
-, makeWrapper, libsodium, cppunit
-, pythonSupport ? true, python, swig
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkgconfig
+, boost
+, gnuradio
+, uhd
+, makeWrapper
+, libsodium
+, cppunit
+, pythonSupport ? true
+, python
+, swig
 }:
 
 assert pythonSupport -> python != null && swig != null;
@@ -18,8 +28,19 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
-    cmake boost gnuradio uhd makeWrapper libsodium cppunit
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+    cmake
+    boost
+    gnuradio
+    uhd
+    makeWrapper
+    libsodium
+    cppunit
+  ] 
+    ++ stdenv.lib.optionals pythonSupport [
+      python
+      swig
+    ]
+  ;
 
   postInstall = ''
     for prog in "$out"/bin/*; do
