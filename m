From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmidinet: 0.2.1 -> 0.4.1
Date: Sun, 01 May 2016 16:27:28 +0000
Message-ID: <15138.patch.6ac9046acfa8@nixpkgs.nixlore.dev>
In-Reply-To: <15138@nixpkgs.nixlore.dev>
References: <15138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15138/commits/6ac9046acfa8b4ed8ec0274387c9a116ee342d1a
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qmidinet/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/qmidinet/default.nix b/pkgs/applications/audio/qmidinet/default.nix
index 42c98cbb1101..f5f3119f73df 100644
--- a/pkgs/applications/audio/qmidinet/default.nix
+++ b/pkgs/applications/audio/qmidinet/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchurl, qt4, alsaLib, libjack2 }:
+{ stdenv, fetchurl, qt5, alsaLib, libjack2 }:
 
 stdenv.mkDerivation rec {
-  version = "0.2.1";
+  version = "0.4.1";
   name = "qmidinet-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/qmidinet/${name}.tar.gz";
-    sha256 = "1a1pj4w74wj1gcfv4a0vzcglmr5sw0xp0y56w8rk3ig4k11xi8sa";
+    sha256 = "1hh06g19lfh6r673avfvy0l2mq999mxk2jnv396226swj97lv7yz";
   };
 
   hardeningDisable = [ "format" ];
 
-  buildInputs = [ qt4 alsaLib libjack2 ];
+  buildInputs = [  qt5.qtbase qt5.qttools alsaLib libjack2 ];
 
   meta = with stdenv.lib; {
     description = "A MIDI network gateway application that sends and receives MIDI data (ALSA Sequencer and/or JACK MIDI) over the network";
