From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctrlr: init at 6.0.35
Date: Mon, 02 Mar 2020 08:31:12 +0000
Message-ID: <81493.patch.e589fa4234f3@nixpkgs.nixlore.dev>
In-Reply-To: <81493@nixpkgs.nixlore.dev>
References: <81493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81493/commits/e589fa4234f339aea5b740402d3ec13538b9cb75
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ctrlr/default.nix     | 54 +++++++++++++++++++
 .../applications/audio/ctrlr/patch-libr-bfd.c | 12 +++++
 pkgs/applications/audio/ctrlr/patch-libr.h    | 25 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/audio/ctrlr/default.nix
 create mode 100644 pkgs/applications/audio/ctrlr/patch-libr-bfd.c
 create mode 100644 pkgs/applications/audio/ctrlr/patch-libr.h

diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
new file mode 100644
index 000000000000..bb2ec9c8f846
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchFromGitHub, pkgconfig, alsaLib, curl, freetype, xorg
+, gtk3, webkitgtk, udev, boost, libbfd, gnome3, makeDesktopItem, lib
+, which }:
+
+let
+  desktopItem = makeDesktopItem rec {
+    name = "Ctrlr";
+    exec = name;
+    desktopName = name;
+    genericName = "Ctrlr MIDI panel";
+    categories = "Audio;AudioVideo;";
+  };
+in stdenv.mkDerivation rec {
+  pname = "ctrlr";
+  # Source/Core/CtrlrRevision.h
+  version = "6.0.35";
+
+  src = fetchFromGitHub {
+    owner = "RomanKubiak";
+    repo = "ctrlr";
+    rev = "8127356e910cd29cc09e19a3a423f2d25dc382f1";
+    sha256 = "0by49k8yn7f8b4v320bwf0qgczmxvzwvn0wsf17v9xmhkdw9vc5n";
+    fetchSubmodules = true;
+  };
+
+  enableParallelBuilding = true;
+
+  patches = lib.optionals (lib.versionAtLeast version "6.0")[
+    ./patch-libr.h
+  ] ++ lib.optionals ((lib.versionOlder libbfd.version "2.34") && (lib.versionAtLeast version "6.0.35")) [
+    ./patch-libr-bfd.c
+  ];
+  patchFlags = [ "-p1" "--binary" ];
+
+  makeFlags = [ "CFLAGS=-I$(src)/JUCE/modules" ];
+
+  buildInputs = [ alsaLib curl freetype xorg.libX11 xorg.libXext
+    xorg.libXinerama gtk3 webkitgtk udev boost libbfd ];
+  nativeBuildInputs = [ pkgconfig ];
+
+  preBuild = ''
+    substituteInPlace JUCE/modules/juce_gui_basics/native/juce_linux_FileChooser.cpp \
+      --replace '"which' '"${which}/bin/which' \
+      --replace '"zenity' '"${gnome3.zenity}/bin/zenity'
+    cd Builds/LinuxMakefile
+  '';
+
+  installPhase = ''
+    install -D -m755 build/Ctrlr $out/bin/Ctrlr
+    install -D -m755 build/Ctrlr.so $out/lib/vst/Ctrlr.so
+    install -D ${desktopItem}/share/applications/Ctrlr.desktop \
+      $out/share/applications/Ctrlr.desktop
+  '';
+}
diff --git a/pkgs/applications/audio/ctrlr/patch-libr-bfd.c b/pkgs/applications/audio/ctrlr/patch-libr-bfd.c
new file mode 100644
index 000000000000..6624345c3cb1
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/patch-libr-bfd.c
@@ -0,0 +1,12 @@
+diff --git a/Source/Misc/libr-bfd.c b/Source/Misc/libr-bfd.c
+index eb7481dd..ad81318f 100644
+--- a/Source/Misc/libr-bfd.c
++++ b/Source/Misc/libr-bfd.c
+@@ -25,7 +25,6 @@
+  *
+  */
+ #ifdef LINUX
+-#define HAVE_BFD_2_34
+ #include "libr.h"
+ /* File access */
+ #include <fcntl.h>
diff --git a/pkgs/applications/audio/ctrlr/patch-libr.h b/pkgs/applications/audio/ctrlr/patch-libr.h
new file mode 100644
index 000000000000..2c8bb24e9f28
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/patch-libr.h
@@ -0,0 +1,25 @@
+diff --git a/Source/Misc/include/libr.h b/Source/Misc/include/libr.h
+index 4c190c76..2ad360da 100644
+--- a/Source/Misc/include/libr.h
++++ b/Source/Misc/include/libr.h
+@@ -27,6 +27,10 @@
+  */
+ 
+ #include <sys/types.h>
++
++/* Define to the version of this package. */
++#define PACKAGE_VERSION ""
++
+ #include <bfd.h>
+ 
+ #define ENABLE_NLS 1
+@@ -110,9 +114,6 @@
+ /* Define to the home page for this package. */
+ #define PACKAGE_URL ""
+ 
+-/* Define to the version of this package. */
+-#define PACKAGE_VERSION ""
+-
+ /* Define to 1 if you have the ANSI C header files. */
+ #define STDC_HEADERS 1
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c74f0718c68..0ec60a208864 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1078,6 +1078,8 @@ in
 
   cpuid = callPackage ../os-specific/linux/cpuid { };
 
+  ctrlr = callPackage ../applications/audio/ctrlr { };
+
   ctrtool = callPackage ../tools/archivers/ctrtool { };
 
   crowbar = callPackage ../tools/security/crowbar { };
