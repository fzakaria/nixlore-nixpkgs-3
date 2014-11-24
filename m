From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rename from faustCompiler to faust-compiler, to be in line with NixOS.
Date: Mon, 24 Nov 2014 15:04:41 +0000
Message-ID: <5113.patch.cb3f5e6b2b8c@nixpkgs.nixlore.dev>
In-Reply-To: <5113@nixpkgs.nixlore.dev>
References: <5113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5113/commits/cb3f5e6b2b8ceebd4ef34eb2fb8a23ceec37b73c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/faust-compiler/default.nix          | 51 +++++++++++++++++++
 .../audio/faustCompiler/default.nix           | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 52 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/applications/audio/faust-compiler/default.nix
 delete mode 100644 pkgs/applications/audio/faustCompiler/default.nix

diff --git a/pkgs/applications/audio/faust-compiler/default.nix b/pkgs/applications/audio/faust-compiler/default.nix
new file mode 100644
index 000000000000..2f79a522547c
--- /dev/null
+++ b/pkgs/applications/audio/faust-compiler/default.nix
@@ -0,0 +1,51 @@
+{ fetchurl, stdenv, unzip }:
+
+stdenv.mkDerivation rec {
+
+  version = "0.9.67";
+  name = "faust-compiler-${version}";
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
diff --git a/pkgs/applications/audio/faustCompiler/default.nix b/pkgs/applications/audio/faustCompiler/default.nix
deleted file mode 100644
index 17bece197428..000000000000
--- a/pkgs/applications/audio/faustCompiler/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ fetchurl, stdenv, unzip }:
-
-stdenv.mkDerivation rec {
-
-  version = "0.9.67";
-  name = "faustCompiler-${version}";
-  src = fetchurl {
-    url = "http://downloads.sourceforge.net/project/faudiostream/faust-${version}.zip";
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
-FPATH="$out"; # <- where to search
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
-      This package has just the compiler. Install faust for the full
-      set of faust2somethingElse tools.
-    '';
-    homepage = http://faust.grame.fr/;
-    downloadPage = http://sourceforge.net/projects/faudiostream/files/;
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.magnetophon ];
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75b7f6b364d4..536838117411 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12372,7 +12372,7 @@ let
 
   fakenes = callPackage ../misc/emulators/fakenes { };
 
-  faustCompiler = callPackage ../applications/audio/faustCompiler { };
+  faust-compiler = callPackage ../applications/audio/faust-compiler { };
 
   fceux = callPackage ../misc/emulators/fceux { };
 
