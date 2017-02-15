From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codelite: init at 10.0
Date: Wed, 15 Feb 2017 03:55:26 +0000
Message-ID: <22816.patch.ea151334bba1@nixpkgs.nixlore.dev>
In-Reply-To: <22816@nixpkgs.nixlore.dev>
References: <22816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22816/commits/ea151334bba13abd628f7db7f05527a751743521
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/codelite/default.nix | 52 +++++++++++++++++++
 pkgs/applications/editors/codelite/glib.patch | 45 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/applications/editors/codelite/default.nix
 create mode 100644 pkgs/applications/editors/codelite/glib.patch

diff --git a/pkgs/applications/editors/codelite/default.nix b/pkgs/applications/editors/codelite/default.nix
new file mode 100644
index 000000000000..d4846af5c501
--- /dev/null
+++ b/pkgs/applications/editors/codelite/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, pkgconfig, wxGTK, gtk2, cmake, sqlite, which, libssh
+, flex, lldb, hunspell, llvmPackages, glib, pcre, bash
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  version = "10.0";
+  pname = "codelite";
+
+  src = fetchFromGitHub {
+    owner = "eranif";
+    repo = "${pname}";
+    rev = "${version}";
+    sha256 = "1n6n4wqdfl2g92b5swz3l394x0xjgim89x3jvwv1gsci7qm90akz";
+  };
+
+  buildInputs = [
+    pkgconfig wxGTK gtk2 cmake sqlite which libssh pcre
+    flex lldb hunspell llvmPackages.clang-unwrapped
+  ];
+
+  prePatch = ''
+    substituteInPlace ./Runtime/codelite_xterm --replace "/bin/bash" "${bash}/bin/bash"
+  '';
+
+  patches = [
+    ./glib.patch
+  ];
+
+  cmakeFlags = [
+    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.dev}/include"
+    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${gtk2.dev}/include"
+    "-DWITH_FLEX=TRUE"
+    "-DCMAKE_LIBRARY_PATH=${llvmPackages.clang-unwrapped}/lib"
+    "-DCMAKE_INCLUDE_PATH=${llvmPackages.clang-unwrapped}/include;${glib.dev}/include/glib-2.0/glib;${gtk2.out}/lib/gtk-2.0/include/"
+    "-DGLIB2_FIND_QUIETLY=FALSE"
+  ];
+
+  preConfigure = ''
+    substituteInPlace ./cmake/Modules/FindLibClang.cmake --replace "/bin/grep" "grep"
+    substituteInPlace ./cmake/Modules/FindGLIB2.cmake --replace "IF (NOT GLIB2_FIND_QUIETLY)" "IF (TRUE)"
+    cmakeFlags="$cmakeFlags -DCL_PREFIX=$out"
+  '';
+
+  meta = with stdenv.lib; {
+    maintainers = [ ];
+    platforms = platforms.all;
+    description = "An open source, free, cross platform IDE for the C/C++ programming languages which runs on all major Platforms ( OSX, Windows and Linux )";
+    homepage = https://codelite.org;
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/applications/editors/codelite/glib.patch b/pkgs/applications/editors/codelite/glib.patch
new file mode 100644
index 000000000000..436a71a2f11a
--- /dev/null
+++ b/pkgs/applications/editors/codelite/glib.patch
@@ -0,0 +1,45 @@
+--- a/CMakeLists.txt	2017-02-15 01:15:44.920978809 -0200
++++ b/CMakeLists.txt	2017-02-15 01:15:44.920978809 -0200
+@@ -248,6 +248,23 @@
+         else (GTK2_FOUND)
+             message(FATAL_ERROR "Could not locate GTK.")
+         endif (GTK2_FOUND)
++        find_package(GLIB2)
++        if (GLIB2_FOUND)
++            include_directories(${GLIB2_INCLUDE_DIRS})
++#           add_${GLIB2_LIBRARIES}
++        else (GLIB2_FOUND)
++            message(FATAL_ERROR "Could not locate GLIB2.")
++        endif (GLIB2_FOUND)
++        find_path(GDK_I NAMES gdkconfig.h)
++        if(GDK_I)
++            include_directories(${GDK_I})
++        else(GDK_I)
++            message (FATAL_ERROR "gdk")
++        endif(GDK_I)
++        find_library(GTK_L libgdk-x11-2.0.so)
++        find_library(GDK_L libgdk-x11-2.0.so)
++        message (${GTK_L})
++        message (${GDK_L})
+     endif()
+ 
+ endif (UNIX AND NOT APPLE)
+--- a/codelitephp/CMakeLists.txt
++++ b/codelitephp/CMakeLists.txt
+@@ -103,4 +115,16 @@
+                      plugin 
+                      ${ADDITIONAL_LIBRARIES} 
+                      ${wxWidgets_LIBRARIES})
++find_library(GTK_L libgtk-x11-2.0)
++find_library(GDK_L libgdk-x11-2.0)
++if(GTK_L)
++  target_link_libraries(PHPUnitTests ${GTK_L})
++else(GTK_L)
++  message(FATAL_ERROR "GTK_L not found")
++endif(GTK_L)
++if(GDK_L)
++  target_link_libraries(PHPUnitTests ${GDK_L})
++else(GDK_L)
++  message(FATAL_ERROR "GDK_L not found")
++endif(GDK_L)
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 855de099cbac..e39ff8c38251 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12782,6 +12782,10 @@ with pkgs;
   codeblocks = callPackage ../applications/editors/codeblocks { };
   codeblocksFull = callPackage ../applications/editors/codeblocks { contribPlugins = true; };
 
+  codelite = callPackage ../applications/editors/codelite {
+    wxGTK = wxGTK30;
+  };
+
   comical = callPackage ../applications/graphics/comical { };
 
   conkeror-unwrapped = callPackage ../applications/networking/browsers/conkeror { };
