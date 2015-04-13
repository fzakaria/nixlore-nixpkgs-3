From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add zita-dpl1, a digital peak limiter.
Date: Mon, 13 Apr 2015 15:35:08 +0000
Message-ID: <7361.patch.af80324a4abb@nixpkgs.nixlore.dev>
In-Reply-To: <7361@nixpkgs.nixlore.dev>
References: <7361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7361/commits/af80324a4abbba7ee6b493081fc3db7280c9ce53
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zita-dpl1/default.nix | 57 +++++++++++++++++++
 .../libraries/libclthreads/default.nix        | 28 +++++++++
 .../libraries/libclxclient/default.nix        | 36 ++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 4 files changed, 127 insertions(+)
 create mode 100644 pkgs/applications/audio/zita-dpl1/default.nix
 create mode 100644 pkgs/development/libraries/libclthreads/default.nix
 create mode 100644 pkgs/development/libraries/libclxclient/default.nix

diff --git a/pkgs/applications/audio/zita-dpl1/default.nix b/pkgs/applications/audio/zita-dpl1/default.nix
new file mode 100644
index 000000000000..4ad75b0557ae
--- /dev/null
+++ b/pkgs/applications/audio/zita-dpl1/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchurl, jack2, cairo, libpng, libXft, libX11, libclthreads, libclxclient, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  name = "zita-dpl1-${version}";
+  version = "0.0.2";
+  src = fetchurl {
+    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${name}.tar.bz2";
+    sha256 = "0jgam98nhsxiga5qn42lvkg6gqnz5cxl1n69b36fbcasgvqdc0mf";
+  };
+
+  libPath = stdenv.lib.makeLibraryPath [
+    libclxclient
+  ];
+
+  buildInputs = [
+   jack2 cairo libpng libXft libX11 libclthreads libclxclient makeWrapper
+  ];
+
+  patchPhase = ''
+    cd source
+    sed -e "s@/usr/local@$out@" -i Makefile
+    sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i zita-dpl1.cc
+    sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i jclient.h
+    sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i styles.h
+    sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i rotary.h
+    sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i mainwin.h
+    sed -e "s@#include <clxclient.h>@#include <${libclxclient}/include>@" -i png2img.*
+  '';
+
+  preBuild = ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS
+      -rpath ${libclxclient}
+    "
+  '';
+  postInstall = ''
+    wrapProgram $out/bin/zita-dpl1 --prefix LD_LIBRARY_PATH : $LD_LIBRARY_PATH:${libclxclient}/lib/
+  '';
+
+  meta = {
+    description = ''
+      A look-ahead digital peak limiter, the kind you would use
+      as the final step to avoid clipping when mastering or mixing.
+    '';
+    longDescription = ''
+      It can be used as an effect on individual instrument tracks as well.
+      Latency is 1.2 ms rounded up to the nearest multiple of 8, 16 or 32
+      samples depending on sampling frequency. This amounts to 56 samples at
+      44.1 kHz, 64 samples at 48 kHz, and twice those values for 88.2 or 96 kHz.
+    '';
+    version = "${version}";
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/zita-dpl1-doc/quickguide.html";
+    license = stdenv.lib.licenses.unfree;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libclthreads/default.nix b/pkgs/development/libraries/libclthreads/default.nix
new file mode 100644
index 000000000000..66369336dfe3
--- /dev/null
+++ b/pkgs/development/libraries/libclthreads/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "libclthreads-${version}";
+  version = "2.4.0";
+  src = fetchurl {
+    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/clthreads-${version}.tar.bz2";
+    sha256 = "1s8xx99z6llv46cvkllmd72v2pkzbfl5gngcql85mf14mxkdb7x6";
+  };
+
+  configurePhase = ''
+    sed -e "s@/usr/local@$out@" -i Makefile
+    sed -e "s@/usr/bin/install@install@" -i Makefile
+    sed -e "s@/sbin/ldconfig@ldconfig@" -i Makefile
+  '';
+
+  meta = {
+    description = ''
+    '';
+    longDescription = ''
+    '';
+    version = "${version}";
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/index.html";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libclxclient/default.nix b/pkgs/development/libraries/libclxclient/default.nix
new file mode 100644
index 000000000000..52043a105135
--- /dev/null
+++ b/pkgs/development/libraries/libclxclient/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, libclthreads, libXft, libX11 }:
+
+stdenv.mkDerivation rec {
+  name = "libclxclient-${version}";
+  version = "3.9.0";
+  src = fetchurl {
+    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/clxclient-${version}.tar.bz2";
+    sha256 = "14l7xrh964gllymraq4n5pgax94p5jsfjslqi5c6637zc4lmgnl0";
+  };
+
+  buildInputs = [
+    libclthreads libXft libX11
+  ];
+
+  configurePhase = ''
+    sed -e "s@/usr/local@$out@" -i Makefile
+    sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i clxclient.h
+    sed -e "s@ldconfig@@" -i Makefile
+  '';
+
+  fixupPhase = ''
+    ln $out/lib/libclxclient.so $out/lib/libclxclient.so.3
+  '';
+
+  meta = {
+    description = ''
+    '';
+    longDescription = ''
+    '';
+    version = "${version}";
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/index.html";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60ed592ae7f6..0f8f5c931aca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1829,6 +1829,10 @@ let
 
   libconfig = callPackage ../development/libraries/libconfig { };
 
+  libclthreads = callPackage ../development/libraries/libclthreads { };
+
+  libclxclient = callPackage ../development/libraries/libclxclient { };
+
   libee = callPackage ../development/libraries/libee { };
 
   libestr = callPackage ../development/libraries/libestr { };
@@ -3243,6 +3247,8 @@ let
 
   zip = callPackage ../tools/archivers/zip { };
 
+  zita-dpl1 = callPackage ../applications/audio/zita-dpl1 { };
+
   zpaq = callPackage ../tools/archivers/zpaq { };
   zpaqd = callPackage ../tools/archivers/zpaq/zpaqd.nix { };
 
