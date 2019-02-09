From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] minimodem: Move from audio to radio
Date: Sat, 09 Feb 2019 15:13:31 +0000
Message-ID: <55483.patch.0dca6cc8e58a@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/0dca6cc8e58ae498e3cf22c63b86941483ae7c3a
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/minimodem/default.nix | 42 -------------------
 pkgs/applications/radio/minimodem/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 43 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/audio/minimodem/default.nix
 create mode 100644 pkgs/applications/radio/minimodem/default.nix

diff --git a/pkgs/applications/audio/minimodem/default.nix b/pkgs/applications/audio/minimodem/default.nix
deleted file mode 100644
index 8d179e8eed11..000000000000
--- a/pkgs/applications/audio/minimodem/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, libtool
-, fftw, fftwSinglePrec, alsaLib, libsndfile, libpulseaudio
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.24-1";
-  pname = "minimodem";
-  name = "${pname}-${version}";
-
-  src = fetchFromGitHub {
-    owner = "kamalmostafa";
-    repo = "minimodem";
-    rev = "${pname}-${version}";
-    sha256 = "1b5xy36fjcp7vkp115dpx4mlmqg2fc7xvxdy648fb8im953bw7ql";
-  };
-
-  nativeBuildInputs = [ pkgconfig autoconf automake libtool ];
-  buildInputs = [ fftw fftwSinglePrec alsaLib libsndfile libpulseaudio ];
-
-  preConfigure = ''
-    aclocal \
-    && autoheader \
-    && automake --gnu --add-missing \
-    && autoconf
-  '';
-
-  meta = {
-    description = "General-purpose software audio FSK modem";
-    longDescription = ''
-    Minimodem is a command-line program which decodes (or generates) audio
-    modem tones at any specified baud rate, using various framing protocols. It
-    acts a general-purpose software FSK modem, and includes support for various
-    standard FSK protocols such as Bell103, Bell202, RTTY, NOAA SAME, and
-    Caller-ID.
-    '';
-    homepage = http://www.whence.com/minimodem/;
-    license = stdenv.lib.licenses.gpl3Plus;
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = with stdenv.lib.maintainers; [ relrod ];
-  };
-}
-
diff --git a/pkgs/applications/radio/minimodem/default.nix b/pkgs/applications/radio/minimodem/default.nix
new file mode 100644
index 000000000000..8d179e8eed11
--- /dev/null
+++ b/pkgs/applications/radio/minimodem/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, libtool
+, fftw, fftwSinglePrec, alsaLib, libsndfile, libpulseaudio
+}:
+
+stdenv.mkDerivation rec {
+  version = "0.24-1";
+  pname = "minimodem";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "kamalmostafa";
+    repo = "minimodem";
+    rev = "${pname}-${version}";
+    sha256 = "1b5xy36fjcp7vkp115dpx4mlmqg2fc7xvxdy648fb8im953bw7ql";
+  };
+
+  nativeBuildInputs = [ pkgconfig autoconf automake libtool ];
+  buildInputs = [ fftw fftwSinglePrec alsaLib libsndfile libpulseaudio ];
+
+  preConfigure = ''
+    aclocal \
+    && autoheader \
+    && automake --gnu --add-missing \
+    && autoconf
+  '';
+
+  meta = {
+    description = "General-purpose software audio FSK modem";
+    longDescription = ''
+    Minimodem is a command-line program which decodes (or generates) audio
+    modem tones at any specified baud rate, using various framing protocols. It
+    acts a general-purpose software FSK modem, and includes support for various
+    standard FSK protocols such as Bell103, Bell202, RTTY, NOAA SAME, and
+    Caller-ID.
+    '';
+    homepage = http://www.whence.com/minimodem/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = with stdenv.lib.platforms; linux;
+    maintainers = with stdenv.lib.maintainers; [ relrod ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0318c081c5d0..3bc2ec4fb513 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18225,7 +18225,7 @@ in
 
   minicom = callPackage ../tools/misc/minicom { };
 
-  minimodem = callPackage ../applications/audio/minimodem { };
+  minimodem = callPackage ../applications/radio/minimodem { };
 
   minidjvu = callPackage ../applications/graphics/minidjvu { };
 
