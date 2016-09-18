From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] arts (tde): init on R14.0.3
Date: Sun, 18 Sep 2016 02:15:32 +0000
Message-ID: <18715.patch.98195328ef55@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/98195328ef558627c0b1c0d5356073ccf3e68d39
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  2 +-
 .../tde/R14/dependencies/arts/default.nix     | 75 +++++++++++++++++++
 2 files changed, 76 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/arts/default.nix

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index 2e8e13ee08f1..83800a0d616f 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -8,5 +8,5 @@ rec {
   tqt3-nothread = callPackage ./dependencies/tqt3 { threadSupport = false; };
   tqt3 = tqt3-thread;
   tqtinterface = callPackage ./dependencies/tqtinterface { };
-
+  arts = callPackage ./dependencies/arts { };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/arts/default.nix b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
new file mode 100644
index 000000000000..1cb845ad22bb
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
@@ -0,0 +1,75 @@
+{ stdenv, fetchurl, pkgconfig, cmake
+, glib, pcre, libtool, libogg, libvorbis
+, tqtinterface
+, audiofileSupport ? true, audiofile ? null
+, lameSupport ? true, lame ? null
+, libmadSupport ? true, libmad ? null
+, libmp3spltSupport ? true, libmp3splt ? null
+, mpdSupport ? true, mpd ? null
+, vorbisToolsSupport ? true, vorbisTools ? null
+, alsaSupport ? true, alsaLib ? null
+, jack2Support ? true, jack2Full ? null
+}:
+
+assert audiofileSupport   -> (audiofile != null);
+assert lameSupport        -> (lame != null);
+assert libmadSupport      -> (libmad != null);
+assert libmp3spltSupport  -> (libmp3splt != null);
+assert mpdSupport         -> (mpd != null);
+assert vorbisToolsSupport -> (vorbisTools != null);
+assert alsaSupport        -> (alsaLib != null);
+assert jack2Support     -> (jack2Full != null);
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "arts-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14.0";
+  minorVer = "3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "0hh7gkyi5q6r5siz41fr5557zqgxlqja9c8yzyxvq2hgsrdh4883";
+  };
+
+  buildInputs = [ pkgconfig cmake libtool glib pcre ];
+  propagatedBuildInputs = [ libogg libvorbis tqtinterface ]
+    ++ optional audiofileSupport audiofile
+    ++ optional lameSupport lame
+    ++ optional libmadSupport libmad
+    ++ optional libmp3spltSupport libmp3splt
+    ++ optional mpdSupport mpd
+    ++ optional vorbisToolsSupport vorbisTools
+    ++ optional alsaSupport alsaLib
+    ++ optional jack2Support jack2Full;
+
+  cmakeFlags = ''
+    -DWITH_ALSA=${if alsaSupport then "ON" else "OFF"}
+    -DWITH_AUDIOFILE=${if audiofileSupport then "ON" else "OFF"}
+    -DWITH_LIBJACK=${if jack2Support then "ON" else "OFF"}
+    -DWITH_MAD=${if libmadSupport then "ON" else "OFF"}
+    -DWITH_SNDIO=OFF
+    -DWITH_ESOUND=OFF
+    -DWITH_VORBIS=ON
+  '';
+
+  preConfigure = ''
+    cd arts
+  '';
+
+  # It doesn't find libmcop.so library without that 'hack'
+  postConfigure = ''
+    export LD_LIBRARY_PATH=$(pwd)/mcop:$LD_LIBRARY_PATH
+  '';
+
+  meta = with stdenv.lib;{
+    description = "Analog Real-Time Synthesizer";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTores ];
+    platforms = platforms.linux;
+  };
+}
+# TODO: investigate about Audio-Convert tool
+# TODO: investigate about jack
