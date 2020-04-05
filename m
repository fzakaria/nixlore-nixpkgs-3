From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/50] gnuradio.plugins.osmosdr: format inputs and args
Date: Sun, 05 Apr 2020 21:49:06 +0000
Message-ID: <84401.patch.cabf7210e7c6@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/cabf7210e7c61ad8ea0edadc75967cf7b437db3a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/gnuradio/plugins/osmosdr.nix        | 36 +++++++++++++++----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
index 1078cf4df684..b38fe074ad2c 100644
--- a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
@@ -1,6 +1,12 @@
-{ stdenv, fetchgit, cmake, pkgconfig, makeWrapper
+{ stdenv
+, fetchgit
+, cmake
+, pkgconfig
+, makeWrapper
 , boost
-, pythonSupport ? true, python, swig
+, pythonSupport ? true
+, python
+, swig
 , airspy
 , gnuradio
 , hackrf
@@ -22,12 +28,28 @@ stdenv.mkDerivation rec {
     sha256 = "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [
+    pkgconfig
+  ];
   buildInputs = [
-    cmake makeWrapper boost
-    airspy gnuradio hackrf libbladeRF rtl-sdr uhd
-  ] ++ stdenv.lib.optionals stdenv.isLinux [ soapysdr-with-plugins ]
-    ++ stdenv.lib.optionals pythonSupport [ python swig ];
+    cmake
+    makeWrapper
+    boost
+    airspy
+    gnuradio
+    hackrf
+    libbladeRF
+    rtl-sdr
+    uhd
+  ]
+    ++ stdenv.lib.optionals stdenv.isLinux [
+      soapysdr-with-plugins
+    ]
+    ++ stdenv.lib.optionals pythonSupport [
+      python
+      swig
+    ]
+  ;
 
   postInstall = ''
     for prog in "$out"/bin/*; do
