From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] gnuradio: add CoreAudio input for Darwin
Date: Wed, 12 Jul 2017 22:07:11 +0000
Message-ID: <27344.patch.e81d84fcea26@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344/commits/e81d84fcea26ab288b4eb5b0d477d2c8112e9762
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
index 9c29aec05ca9..3f8c5295111a 100644
--- a/pkgs/applications/misc/gnuradio/default.nix
+++ b/pkgs/applications/misc/gnuradio/default.nix
@@ -15,6 +15,7 @@
 , wxPython, lxml
 # => gr-audio: audio subsystems (system/OS dependent)
 , alsaLib   # linux   'audio-alsa'
+, CoreAudio # darwin  'audio-osx'
 # => uhd: the Ettus USRP Hardware Driver Interface
 , uhd
 # => gr-video-sdl: PAL and NTSC display
@@ -39,7 +40,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost fftw python swig2 lxml qt4
     qwt SDL libusb1 uhd gsl
-  ] ++ stdenv.lib.optionals stdenv.isLinux  [ alsaLib   ];
+  ] ++ stdenv.lib.optionals stdenv.isLinux  [ alsaLib   ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreAudio ];
+
   propagatedBuildInputs = [
     cheetah numpy scipy matplotlib pyqt4 pygtk wxPython pyopengl
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc99bd65d9e..311bd4c5fe94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14648,6 +14648,7 @@ with pkgs;
 
   gnuradio = callPackage ../applications/misc/gnuradio {
     inherit (python2Packages) cheetah lxml matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
+    inherit (darwin.apple_sdk.frameworks) CoreAudio;
     fftw = fftwFloat;
     qwt = qwt6_qt4;
   };
