From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Adding MuseScore, builds but doesn't install
Date: Fri, 08 Jun 2012 16:45:27 +0000
Message-ID: <9.patch.156cb43a473c@nixpkgs.nixlore.dev>
In-Reply-To: <9@nixpkgs.nixlore.dev>
References: <9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9/commits/156cb43a473c9ce63cd5a3bdbaabc17df74153c7
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 39 +++++++++++
 .../musescore/musescore-1.2-cflags.patch      | 64 +++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/applications/audio/musescore/default.nix
 create mode 100644 pkgs/applications/audio/musescore/musescore-1.2-cflags.patch

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
new file mode 100644
index 000000000000..d12c868c6971
--- /dev/null
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, alsaLib, cmake, freetype, jackaudio, libsndfile, pkgconfig, qt4 }:
+stdenv.mkDerivation rec {
+  version = "1.2";
+  name = "musescore-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/mscore/mscore-${version}-nopdf.tar.bz2";
+    sha256 = "05h2ika0qyqa5xd03nd45acsfpq8brkd5b4ca4n6n7cljyb0sjrc";
+  };
+
+  buildInputs = [ alsaLib cmake freetype libsndfile pkgconfig qt4 jackaudio ];
+
+  # Thanks Gentoo!
+  # http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/media-sound/musescore/files/musescore-1.2-cflags.patch
+  patches = [ ./musescore-1.2-cflags.patch ];
+
+  preConfigure = ''
+    cd mscore
+    sed -e "s@/usr/include/freetype2@${freetype}/include/freetype2@" \
+      -i mscore/CMakeLists.txt
+    
+  '';
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RELEASE" ];
+
+  buildPhase = "make -f Makefile";
+
+  # installPhase = ''
+  #   make package
+  # '';
+
+  meta = with stdenv.lib; {
+    description = "Music composition & notation software";
+    homepage = http://musescore.org;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.goibhniu ];
+  };
+}
diff --git a/pkgs/applications/audio/musescore/musescore-1.2-cflags.patch b/pkgs/applications/audio/musescore/musescore-1.2-cflags.patch
new file mode 100644
index 000000000000..d3450b8cae92
--- /dev/null
+++ b/pkgs/applications/audio/musescore/musescore-1.2-cflags.patch
@@ -0,0 +1,64 @@
+--- mscore-1.2/mscore/al/CMakeLists.txt
++++ mscore-1.2/mscore/al/CMakeLists.txt
+@@ -42,7 +42,7 @@
+ 
+ set_source_files_properties(
+    dsp.cpp xml.cpp tempo.cpp sig.cpp pos.cpp fraction.cpp
+-   PROPERTIES COMPILE_FLAGS "-include ${PROJECT_BINARY_DIR}/all.h -g -Wall -Wextra -Winvalid-pch"
++   PROPERTIES COMPILE_FLAGS "-include ${PROJECT_BINARY_DIR}/all.h -Wall -Wextra -Winvalid-pch"
+    )
+ 
+ set_source_files_properties(dspSSE.cpp
+--- mscore-1.2/mscore/awl/CMakeLists.txt
++++ mscore-1.2/mscore/awl/CMakeLists.txt
+@@ -61,7 +61,7 @@
+ 
+ set_target_properties( awl
+    PROPERTIES COMPILE_FLAGS
+-      "-include ${PROJECT_BINARY_DIR}/all.h -g -Wall -Wextra -Winvalid-pch"
++      "-include ${PROJECT_BINARY_DIR}/all.h -Wall -Wextra -Winvalid-pch"
+    )
+ 
+ ADD_DEPENDENCIES(awl mops1)
+--- mscore-1.2/mscore/CMakeLists.txt
++++ mscore-1.2/mscore/CMakeLists.txt
+@@ -253,9 +253,6 @@
+    WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+    )
+ 
+-set(CMAKE_CXX_FLAGS_DEBUG   "")
+-set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")
+-
+ if (CMAKE_BUILD_TYPE STREQUAL "DEBUG")
+       if (MINGW)
+             set(FLAGS -DQT_DEBUG -DQT_DLL)
+@@ -264,9 +261,9 @@
+       endif (MINGW)
+ else (CMAKE_BUILD_TYPE STREQUAL "DEBUG")
+       if (MINGW)
+-            set(FLAGS -O2 -DNDEBUG -DQT_DLL -DQT_NO_DEBUG)
++            set(FLAGS -DNDEBUG -DQT_DLL -DQT_NO_DEBUG)
+       else (MINGW)
+-            set(FLAGS -O2 -DNDEBUG -DQT_NO_DEBUG)
++            set(FLAGS -DNDEBUG -DQT_NO_DEBUG)
+       endif (MINGW)
+ endif (CMAKE_BUILD_TYPE STREQUAL "DEBUG")
+ 
+@@ -276,7 +273,7 @@
+       add_custom_command(
+          OUTPUT ${PROJECT_BINARY_DIR}/all.h.pch
+          COMMAND ${CMAKE_CXX_COMPILER}
+-           -x c++-header -g ${FLAGS}
++           -x c++-header ${FLAGS}
+            -I${QT_INCLUDE_DIR}
+            -o all.h.pch all.h
+          DEPENDS ${PROJECT_BINARY_DIR}/all.h
+@@ -287,7 +284,7 @@
+       add_custom_command(
+          OUTPUT ${PROJECT_BINARY_DIR}/all.h.gch
+          COMMAND ${CMAKE_CXX_COMPILER}
+-           -x c++-header -g  ${FLAGS} -m32
++           -x c++-header ${FLAGS}
+            -I${QT_HEADERS_DIR}
+            -o all.h.gch all.h
+          DEPENDS ${PROJECT_BINARY_DIR}/all.h
