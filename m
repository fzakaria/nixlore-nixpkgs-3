From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zrythm: init at 0.8.252
Date: Sun, 19 Apr 2020 12:03:53 +0000
Message-ID: <85553.patch.eb3c9eb974e7@nixpkgs.nixlore.dev>
In-Reply-To: <85553@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553/commits/eb3c9eb974e71789e0498cc00751d4d78857cbfa
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 123 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   2 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/applications/audio/zrythm/default.nix

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
new file mode 100644
index 000000000000..c2080797e250
--- /dev/null
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -0,0 +1,123 @@
+{ stdenv
+, fetchFromGitHub
+, SDL2
+, alsaLib
+, audec
+, bash
+, bash-completion
+, carla
+, chromaprint
+, ffmpeg
+, fftw
+, fftwFloat
+, git
+, gtk3
+, gtksourceview3
+, guile
+, help2man
+, libcyaml
+, libgtop
+, libjack2
+, libsamplerate
+, libsndfile
+, libxml2
+, libyaml
+, lilv
+, meson
+, ninja
+, pandoc
+, pcre
+, pkg-config
+, python3
+, rtaudio
+, rtmidi
+, rubberband
+, serd
+, sord
+, sratom
+, texi2html
+, wrapGAppsHook
+, xdg_utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zrythm";
+  version = "0.8.252";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m7i8f5y3lvkbflys0iblkl6ksw6kn2b64k6gy10yd549n8adx69";
+  };
+
+  nativeBuildInputs = [
+    audec
+    git
+    gtk3
+    help2man
+    libxml2
+    meson
+    ninja
+    pandoc
+    pkg-config
+    python3
+    python3.pkgs.sphinx
+    texi2html
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    alsaLib
+    bash-completion
+    carla
+    chromaprint
+    ffmpeg
+    fftw
+    fftwFloat
+    gtksourceview3
+    guile
+    libcyaml
+    libgtop
+    libjack2
+    libsamplerate
+    libsndfile
+    libyaml
+    lilv
+    pcre
+    rtaudio
+    rtmidi
+    rubberband
+    serd
+    sord
+    sratom
+    xdg_utils
+  ];
+
+  mesonFlags = [
+    "-Denable_ffmpeg=true"
+    "-Denable_rtmidi=true"
+    "-Denable_rtaudio=true"
+    "-Denable_sdl=true"
+    "-Dmanpage=true"
+    "-Duser_manual=true"
+  ];
+
+  postPatch = ''
+    chmod +x resources/gen_gtk_resources_xml_wrap.sh # patchShebangs only works on executable files
+    patchShebangs resources/gen_gtk_resources_xml_wrap.sh
+  '';
+
+  preInstall = ''
+    patchShebangs meson_post_install_wrap.sh # gets created during build.
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.zrythm.org";
+    description = "highly automated and intuitive digital audio workstation";
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34cf4550c0a3..6824597b67df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23007,6 +23007,8 @@ in
 
   zotero = callPackage ../applications/office/zotero { };
 
+  zrythm = callPackage ../applications/audio/zrythm { };
+
   zscroll = callPackage ../applications/misc/zscroll {};
 
   zynaddsubfx = callPackage ../applications/audio/zynaddsubfx { };
