From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] New application giada initialized at 0.15.4
Date: Mon, 25 Mar 2019 01:09:46 +0000
Message-ID: <58233.patch.e8b5f1b5528d@nixpkgs.nixlore.dev>
In-Reply-To: <58233@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233/commits/e8b5f1b5528dc521f8f87e1fc64f589fe0d80f41
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/giada/default.nix | 73 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/audio/giada/default.nix

diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
new file mode 100644
index 000000000000..e5d6c5fa42ac
--- /dev/null
+++ b/pkgs/applications/audio/giada/default.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, fetchFromGitHub
+, autoconf
+, automake
+, libtool
+, fltk
+, libsndfile
+, libsamplerate
+, jansson
+, rtmidi
+, xorg
+, libjack2
+, alsaLib
+, libpulseaudio
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "giada";
+  version = "0.15.4";
+
+  meta = with stdenv.lib;
+    { description = "Hardcore loop machine";
+      longDescription = ''
+        Giada is a free, minimal, hardcore audio tool for DJs, live performers
+        and electronic musicians. How does it work? Just pick up your channel,
+        fill it with samples or MIDI events and start the show by using this
+        tiny piece of software as a loop machine, drum machine, sequencer,
+        live sampler or yet as a plugin/effect host.
+      '';
+      homepage = https://www.giadamusic.com;
+      platforms = platforms.linux;
+      license = lib.licenses.gpl3;
+    };
+
+  src = fetchFromGitHub {
+    owner = "monocasual";
+    repo = "giada";
+    rev = "0e9a7aa5184dc73c6d39e2e5ee6c088c46b28aa6";
+    sha256 = "17ggz04gczldhy2lf0v36bgc29dyjpjbxd0f3jj7y4sv2ya5bwv9";
+  };
+
+  buildInputs = [
+    autoconf
+    automake
+    libtool
+    fltk
+    libsndfile
+    libsamplerate
+    jansson
+    rtmidi
+    xorg.libXpm
+    xorg.libXcursor
+    xorg.libXinerama
+    libjack2
+    alsaLib
+    libpulseaudio
+  ];
+
+  buildPhase = ''
+    bash autogen.sh
+    ./configure --target=linux
+    make
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp giada $out
+  '';
+
+  # you need to create $HOME/.giada/midimaps directory for midi assignment
+  # to work correctly, Giada does not create this directory automatically.
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ace5f7c99cb..06bc7bb7a962 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2967,6 +2967,8 @@ in
 
   ggobi = callPackage ../tools/graphics/ggobi { };
 
+  giada = callPackage ../applications/audio/giada { };
+
   gibo = callPackage ../tools/misc/gibo { };
 
   gifsicle = callPackage ../tools/graphics/gifsicle { };
