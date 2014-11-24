From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adopt a new naming scheme to better allign with upstream: faustCompiler is just the compiler, faustTools will be the build scripts plus environment, and faust will contain both.
Date: Mon, 24 Nov 2014 15:04:40 +0000
Message-ID: <5113.patch.0f5b32f80725@nixpkgs.nixlore.dev>
In-Reply-To: <5113@nixpkgs.nixlore.dev>
References: <5113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5113/commits/0f5b32f80725380eb67e0ed34bed9eff4a7af5d4
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/default.nix     | 48 -----------------
 .../audio/faustCompiler/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 52 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/audio/faust/default.nix
 create mode 100644 pkgs/applications/audio/faustCompiler/default.nix

diff --git a/pkgs/applications/audio/faust/default.nix b/pkgs/applications/audio/faust/default.nix
deleted file mode 100644
index bcfd6020a4fc..000000000000
--- a/pkgs/applications/audio/faust/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ fetchurl, stdenv, unzip }:
-
-stdenv.mkDerivation rec {
-
-  version = "0.9.67";
-  name = "faust-${version}";
-  src = fetchurl {
-    url = "http://downloads.sourceforge.net/project/faudiostream/${name}.zip";
-    sha256 = "068vl9536zn0j4pknwfcchzi90rx5pk64wbcbd67z32w0csx8xm1";
-  };
-
-  buildInputs = [ unzip ];
-
-  patchPhase=''
-    sed -i '77,101d' Makefile
-    sed -i 's#?= $(shell uname -s)#:= Linux#g'  architecture/osclib/oscpack/Makefile
-    sed -e "s@\$FAUST_INSTALL /usr/local /usr /opt /opt/local@$out@g" -i tools/faust2appls/faustpath
-    '';
-
-  postInstallPhase=''
-    rm -rf $out/include/
-    '';
-  
-  makeFlags="PREFIX=$(out)";
-
-  meta = with stdenv.lib; {
-    description = "A functional programming language for realtime audio signal processing";
-    longDescription = ''
-      FAUST (Functional Audio Stream) is a functional programming
-      language specifically designed for real-time signal processing
-      and synthesis. FAUST targets high-performance signal processing
-      applications and audio plug-ins for a variety of platforms and
-      standards.
-      The Faust compiler translates DSP specifications into very
-      efficient C++ code. Thanks to the notion of architecture,
-      FAUST programs can be easily deployed on a large variety of
-      audio platforms and plugin formats (jack, alsa, ladspa, maxmsp,
-      puredata, csound, supercollider, pure, vst, coreaudio) without
-      any change to the FAUST code.
-    '';
-    homepage = http://faust.grame.fr/;
-    downloadPage = http://sourceforge.net/projects/faudiostream/files/;
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.magnetophon ];
-  };
-}
-
diff --git a/pkgs/applications/audio/faustCompiler/default.nix b/pkgs/applications/audio/faustCompiler/default.nix
new file mode 100644
index 000000000000..17bece197428
--- /dev/null
+++ b/pkgs/applications/audio/faustCompiler/default.nix
@@ -0,0 +1,51 @@
+{ fetchurl, stdenv, unzip }:
+
+stdenv.mkDerivation rec {
+
+  version = "0.9.67";
+  name = "faustCompiler-${version}";
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/project/faudiostream/faust-${version}.zip";
+    sha256 = "068vl9536zn0j4pknwfcchzi90rx5pk64wbcbd67z32w0csx8xm1";
+  };
+
+  buildInputs = [ unzip ];
+
+  patchPhase=''
+    sed -i '77,101d' Makefile
+    sed -i 's#?= $(shell uname -s)#:= Linux#g'  architecture/osclib/oscpack/Makefile
+    sed -e "s@\$FAUST_INSTALL /usr/local /usr /opt /opt/local@$out@g" -i tools/faust2appls/faustpath
+    '';
+
+  postInstallPhase=''
+    rm -rf $out/include/
+    '';
+  
+  makeFlags="PREFIX=$(out)";
+FPATH="$out"; # <- where to search
+
+  meta = with stdenv.lib; {
+    description = "A functional programming language for realtime audio signal processing";
+    longDescription = ''
+      FAUST (Functional Audio Stream) is a functional programming
+      language specifically designed for real-time signal processing
+      and synthesis. FAUST targets high-performance signal processing
+      applications and audio plug-ins for a variety of platforms and
+      standards.
+      The Faust compiler translates DSP specifications into very
+      efficient C++ code. Thanks to the notion of architecture,
+      FAUST programs can be easily deployed on a large variety of
+      audio platforms and plugin formats (jack, alsa, ladspa, maxmsp,
+      puredata, csound, supercollider, pure, vst, coreaudio) without
+      any change to the FAUST code.
+      This package has just the compiler. Install faust for the full
+      set of faust2somethingElse tools.
+    '';
+    homepage = http://faust.grame.fr/;
+    downloadPage = http://sourceforge.net/projects/faudiostream/files/;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.magnetophon ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a35576a4f1a5..75b7f6b364d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12372,7 +12372,7 @@ let
 
   fakenes = callPackage ../misc/emulators/fakenes { };
 
-  faust = callPackage ../applications/audio/faust { };
+  faustCompiler = callPackage ../applications/audio/faustCompiler { };
 
   fceux = callPackage ../misc/emulators/fceux { };
 
