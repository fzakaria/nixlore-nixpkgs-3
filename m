From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paulstretch: init at version 2.2-2
Date: Wed, 13 Mar 2019 16:33:07 +0000
Message-ID: <57589.patch.793ed26c1ef1@nixpkgs.nixlore.dev>
In-Reply-To: <57589@nixpkgs.nixlore.dev>
References: <57589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57589/commits/793ed26c1ef1f95d5524ef2ac347bdcec067c281
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a neat little program for extreme sound stretching and it was
not in the repo yet.
---
 .../audio/paulstretch/default.nix             | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/audio/paulstretch/default.nix

diff --git a/pkgs/applications/audio/paulstretch/default.nix b/pkgs/applications/audio/paulstretch/default.nix
new file mode 100644
index 000000000000..a172238c8674
--- /dev/null
+++ b/pkgs/applications/audio/paulstretch/default.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, fetchFromGitHub
+, audiofile
+, libvorbis
+, fltk
+, fftw
+, fftwFloat
+, minixml
+, pkgconfig
+, libmad
+, libjack2
+, portaudio
+, libsamplerate
+}:
+with (import <nixpkgs> {});
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "paulstretch";
+  version = "2.2-2";
+
+  meta = with stdenv.lib;
+    { description = "Produces high quality extreme sound stretching.";
+      longDescription = ''
+        This is a program for stretching the audio. It is suitable only for
+        extreme sound stretching of the audio (like 50x) and for applying
+        special effects by "spectral smoothing" the sounds.
+        It can transform any sound/music to a texture.
+      '';
+      homepage = http://hypermammut.sourceforge.net/paulstretch/;
+      platforms = platforms.linux;
+      license = lib.licenses.gpl2;
+    };
+
+  src = fetchFromGitHub {
+    owner = "paulnasca";
+    repo = "paulstretch_cpp";
+    rev = "7f5c3993abe420661ea0b808304b0e2b4b0048c5";
+    sha256 = "06dy03dbz1yznhsn0xvsnkpc5drzwrgxbxdx0hfpsjn2xcg0jrnc";
+  };
+
+  buildInputs = [
+    audiofile
+    libvorbis
+    fltk
+    fftw
+    fftwFloat
+    minixml
+    pkgconfig
+    libmad
+    libjack2
+    portaudio
+    libsamplerate
+  ];
+
+  buildPhase = ''
+    bash compile_linux_fftw_jack.sh
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp paulstretch $out
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 394a11ac8bca..ab14516e6dc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4542,6 +4542,8 @@ with pkgs;
 
   parted = callPackage ../tools/misc/parted { };
 
+  paulstretch = callPackage ../applications/audio/paulstretch { };
+
   pell = callPackage ../applications/misc/pell { };
 
   pepper = callPackage ../tools/admin/salt/pepper { };
