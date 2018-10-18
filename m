From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] jack-tools package
Date: Thu, 18 Oct 2018 20:43:28 +0000
Message-ID: <48684.patch.43ab59a478e7@nixpkgs.nixlore.dev>
In-Reply-To: <48684@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684/commits/43ab59a478e72fb76d15bf401efc619e4d42adac
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/jack-tools/default.nix       | 72 +++++++++++++++++++
 .../audio/jack-tools/jack-tools-curses.patch  | 13 ++++
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/tools/audio/jack-tools/default.nix
 create mode 100644 pkgs/tools/audio/jack-tools/jack-tools-curses.patch

diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
new file mode 100644
index 000000000000..d4d05b56ade0
--- /dev/null
+++ b/pkgs/tools/audio/jack-tools/default.nix
@@ -0,0 +1,72 @@
+{ stdenv, fetchgit, pkgconfig, libjack2, alsaLib, libGL, libGLU
+,freeglut, libsndfile, libsamplerate, liblo, ncurses, libtool, xorg, asciidoc, libxslt, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "jack-tools-${version}";
+  version = "20131226";
+
+  src = fetchgit {
+    url    = https://salsa.debian.org/multimedia-team/jack-tools.git;
+    rev    = "6f2a666d6859e7ef764145a73bdd5985ff850173";
+    sha256 = "003pnyqbhncal5azf8qznz34mja4ywbgbmfkdfyizz12j4awscw4";
+  };
+
+
+#  nativeBuildInputs = [ pkgconfig ];
+ 
+ buildInputs = [
+    libjack2
+    alsaLib
+    libGL
+    libGLU
+    freeglut
+    libsndfile
+    libsamplerate
+    liblo
+    ncurses
+    libtool
+    xorg.libXext
+    xorg.libXt
+    asciidoc
+    libxslt
+    libxml2 
+  ];
+
+#  NIX_CFLAGS_COMPILE = "-fpermissive";
+
+#  configureFlags = [
+#    "--with-faac-prefix=${faac}"
+#    "--with-lame-prefix=${lame.lib}"
+#  ];
+
+  buildPhase = ''
+    make mk-local-c-common
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp jack-dl $out/bin
+    cp jack-osc $out/bin
+    cp jack-play $out/bin
+    cp jack-plumbing $out/bin
+    cp jack-record $out/bin
+    cp jack-scope $out/bin
+    cp jack-transport $out/bin
+    cp jack-udp $out/bin
+    cp jack-dl $out/bin
+
+
+  '';
+
+ patches = [ ./jack-tools-curses.patch ];
+
+#  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://rd.slavepianos.org/r/d/darcsweb.cgi?r=rju;
+    description = "jackd utilities";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ ikervagyok fpletz ];
+  };
+}
diff --git a/pkgs/tools/audio/jack-tools/jack-tools-curses.patch b/pkgs/tools/audio/jack-tools/jack-tools-curses.patch
new file mode 100644
index 000000000000..a025a5c3c515
--- /dev/null
+++ b/pkgs/tools/audio/jack-tools/jack-tools-curses.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 41feb23..695fb5a 100644
+--- a/Makefile
++++ b/Makefile
+@@ -7,7 +7,7 @@ LDLIBS=c-common/lib-c-common.a -ljack -lpthread -lm
+ all: $(bin)
+ 
+ jack-transport: jack-transport.c
+-	gcc $(CFLAGS) -o jack-transport jack-transport.c $(LDLIBS) -lcurses
++	gcc $(CFLAGS) -o jack-transport jack-transport.c $(LDLIBS) -lncurses
+ 
+ jack-dl: jack-dl.c
+ 	gcc $(CFLAGS) -o jack-dl jack-dl.c $(LDLIBS) -ldl -llo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0dd2c40cdc4..28c6ecbef482 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22699,4 +22699,7 @@ with pkgs;
   };
 
   tsung = callPackage ../applications/networking/tsung {};
+
+  jack-tools = callPackage ../tools/audio/jack-tools {};
+
 }
