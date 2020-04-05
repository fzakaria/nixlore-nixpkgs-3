From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/50] gnuradio.plugins.gsm: format inputs and args
Date: Sun, 05 Apr 2020 21:49:18 +0000
Message-ID: <84401.patch.a5fe515291d7@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/a5fe515291d7a2cce4cd92ddec8069ffb4e1840f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/gnuradio/plugins/gsm.nix            | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/gsm.nix b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
index e0b8d7dd44f7..fda336fbc953 100644
--- a/pkgs/applications/radio/gnuradio/plugins/gsm.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
@@ -1,6 +1,16 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, makeWrapper, cppunit, libosmocore, gr-osmosdr
-, pythonSupport ? true, python, swig
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkgconfig
+, boost
+, gnuradio
+, makeWrapper
+, cppunit
+, libosmocore
+, gr-osmosdr
+, pythonSupport ? true
+, python
+, swig
 }:
 
 assert pythonSupport -> python != null && swig != null;
@@ -18,8 +28,19 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
-    cmake boost gnuradio makeWrapper cppunit libosmocore gr-osmosdr
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+    cmake
+    boost
+    gnuradio
+    makeWrapper
+    cppunit
+    libosmocore
+    gr-osmosdr
+  ]
+    ++ stdenv.lib.optionals pythonSupport [
+      python
+      swig
+    ]
+  ;
 
   postInstall = ''
     for prog in "$out"/bin/*; do
