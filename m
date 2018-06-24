From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] muse: init at version 3.0.2
Date: Sun, 24 Jun 2018 23:40:40 +0000
Message-ID: <42544.patch.6e89491fa179@nixpkgs.nixlore.dev>
In-Reply-To: <42544@nixpkgs.nixlore.dev>
References: <42544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42544/commits/6e89491fa179decb116297354bb9c1e734cb31e1
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added MusE; an application for working with midi. Allowing recording
from midi instruments, playback and editing of midi files.
---
 pkgs/applications/audio/muse/default.nix | 75 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/applications/audio/muse/default.nix

diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
new file mode 100644
index 000000000000..472c258e0d75
--- /dev/null
+++ b/pkgs/applications/audio/muse/default.nix
@@ -0,0 +1,75 @@
+{ stdenv
+, libjack2
+, qt5
+, cmake
+, libsndfile
+, libsamplerate
+, ladspaH
+, fluidsynth
+, alsaLib
+, rtaudio
+, lash
+, dssi
+, liblo
+, pkgconfig
+, gitAndTools
+}:
+
+stdenv.mkDerivation rec {
+  name = "muse-sequencer-${version}";
+  version = "3.0.2";
+
+  meta = with stdenv.lib; {
+    homepage = http://www.muse-sequencer.org;
+    description = "MIDI/Audio sequencer with recording and editing capabilities";
+    longDescription = ''
+      MusE is a MIDI/Audio sequencer with recording and editing capabilities
+      written originally by Werner Schweer now developed and maintained
+      by the MusE development team.
+
+      MusE aims to be a complete multitrack virtual studio for Linux,
+      it is published under the GNU General Public License.
+    '';
+    license = stdenv.lib.licenses.gpl2;
+  };
+
+  src =
+    fetchGit {
+      url = "https://github.com/muse-sequencer/muse.git";
+      rev = "02d9dc6abd757c3c1783fdd46dacd3c4ef2c0a6d";
+    };
+
+
+  buildInputs = [
+    libjack2
+    qt5.qtbase
+    qt5.qtx11extras
+    qt5.qtsvg
+    qt5.qttools
+    cmake
+    libsndfile
+    libsamplerate
+    ladspaH
+    fluidsynth
+    alsaLib
+    rtaudio
+    lash
+    dssi
+    liblo
+    pkgconfig
+    gitAndTools.gitFull
+  ];
+
+  sourceRoot = "source/muse3";
+
+  buildPhase = ''
+    cd ..
+    bash compile_muse.sh
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cd build
+    make install
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c5ecb49bc3f..8522c8c0d4ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21012,6 +21012,8 @@ with pkgs;
 
   mupen64plus = callPackage ../misc/emulators/mupen64plus { };
 
+  muse = callPackage ../applications/audio/muse { };
+
   mynewt-newt = callPackage ../tools/package-management/mynewt-newt { };
 
   inherit (callPackages ../tools/package-management/nix {
