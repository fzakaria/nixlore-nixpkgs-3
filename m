From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add fmit: Free Musical Instrument Tuner
Date: Sun, 11 Jan 2015 02:32:12 +0000
Message-ID: <5705.patch.9fc1a35784fa@nixpkgs.nixlore.dev>
In-Reply-To: <5705@nixpkgs.nixlore.dev>
References: <5705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5705/commits/9fc1a35784fa82c96b60a2d0633ecc687a12c711
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fmit/default.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/audio/fmit/default.nix

diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
new file mode 100644
index 000000000000..0c12778089be
--- /dev/null
+++ b/pkgs/applications/audio/fmit/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, alsaLib, cmake, fftw, freeglut, jack2, libXmu, qt4 }:
+
+stdenv.mkDerivation rec {
+  version = "0.99.5";
+  name = "fmit-${version}";
+
+  src = fetchurl {
+    url = "http://download.gna.org/fmit/${name}-Source.tar.bz2";
+    sha256 = "1rc84gi27jmq2smhk0y0p2xyypmsz878vi053iqns21k848g1491";
+  };
+
+  # Also update longDescription when adding/removing sound libraries
+  buildInputs = [ alsaLib cmake fftw freeglut jack2 libXmu qt4 ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Free Musical Instrument Tuner";
+    longDescription = ''
+      Software for tuning musical instruments. Uses Qt as GUI library and
+      ALSA or JACK as sound input library.
+    '';
+    homepage = http://home.gna.org/fmit/index.html;
+    license = with licenses; gpl3Plus;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66dba26f70cf..79ea41ae023f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9755,6 +9755,8 @@ let
 
   fluidsynth = callPackage ../applications/audio/fluidsynth { };
 
+  fmit = callPackage ../applications/audio/fmit { };
+
   focuswriter = callPackage ../applications/editors/focuswriter { };
 
   fossil = callPackage ../applications/version-management/fossil { };
