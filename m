From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Semi-working state
Date: Wed, 03 Oct 2018 07:14:17 +0000
Message-ID: <47707.patch.de12df521286@nixpkgs.nixlore.dev>
In-Reply-To: <47707@nixpkgs.nixlore.dev>
References: <47707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47707/commits/de12df521286f5c14ac7117fe7918060e82ddeeb
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio/3_8.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gnuradio/3_8.nix b/pkgs/applications/misc/gnuradio/3_8.nix
index 103b739672ab..ba1bc31f020a 100644
--- a/pkgs/applications/misc/gnuradio/3_8.nix
+++ b/pkgs/applications/misc/gnuradio/3_8.nix
@@ -11,7 +11,7 @@ pyaml, sphinx, lxml, pygobject3, pycairo, gtk3, gobjectIntrospection
 # => gr-wavelet: collection of wavelet blocks
 , gsl
 # => gr-qtgui: the Qt-based GUI
-, qt5, qwt, qwt6, pyqt5
+, qt5, qwt, pyqt5
 # => gr-audio: audio subsystems (system/OS dependent)
 , alsaLib   # linux   'audio-alsa'
 , CoreAudio # darwin  'audio-osx'
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
         pycairo
         gtk3
         gobjectIntrospection
-        qwt
         (python3.withPackages (ps : with ps; [pygobject3]))
   ];
 
