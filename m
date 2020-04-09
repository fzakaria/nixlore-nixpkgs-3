From: "Edward Amsden" <edward@blackriversoft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: build with cmake instead of autoconf so that cmake package is exported
Date: Thu, 09 Apr 2020 15:40:56 +0000
Message-ID: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <84824@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824/commits/0351abd8cb0f8e7d37102b6a88d59c100df6dd8a
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/protobuf/generic-v3.nix         | 66 +++++++++++--------
 .../protobuf-3.6-cmake-versionrc.patch        | 13 ++++
 .../libraries/protobuf/protobuf-cmake.patch   | 13 ++++
 3 files changed, 63 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/protobuf-3.6-cmake-versionrc.patch
 create mode 100644 pkgs/development/libraries/protobuf/protobuf-cmake.patch

diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
index 4166aac7246b..19d47d1964aa 100644
--- a/pkgs/development/libraries/protobuf/generic-v3.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3.nix
@@ -1,16 +1,12 @@
-{ stdenv
-, fetchFromGitHub
-, autoreconfHook, zlib, gmock, buildPackages
+{ stdenv, fetchFromGitHub, lib
+, zlib, cmake, gmock
 , version, sha256
 , ...
 }:
-
-let
-mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
+stdenv.mkDerivation rec {
+  # make sure you test also -A pythonPackages.protobuf
   pname = "protobuf";
   inherit version;
-
-  # make sure you test also -A pythonPackages.protobuf
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf";
@@ -18,29 +14,43 @@ mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
     inherit sha256;
   };
 
-  postPatch = ''
-    rm -rf gmock
-    cp -r ${gmock.src}/googlemock gmock
-    cp -r ${gmock.src}/googletest googletest
-    chmod -R a+w gmock
-    chmod -R a+w googletest
-    ln -s ../googletest gmock/gtest
-  '' + stdenv.lib.optionalString stdenv.isDarwin ''
-    substituteInPlace src/google/protobuf/testing/googletest.cc \
-      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
-  '';
+  patches =
+    [ ./protobuf-cmake.patch ]
+    # In version 3.6.X,
+    # CMake doesn't generate the version.rc file from version.rc.in.
+    ++ lib.optional
+       (lib.versionAtLeast version "3.6" && lib.versionOlder version "3.7")
+       ./protobuf-3.6-cmake-versionrc.patch;
 
-  nativeBuildInputs = [ autoreconfHook buildPackages.which buildPackages.stdenv.cc buildProtobuf ];
+  postPatch = 
+    (if lib.versionAtLeast version "3.6.0"
+     then ''
+       rm -rf third_party/googletest
+       cp -a ${gmock.src} third_party/googletest
+       chmod -R a+w third_party/googletest
+       ''
+     else ''
+     cp -a ${gmock.src}/googlemock gmock
+     cp -a ${gmock.src}/googletest googletest
+     chmod -R a+w gmock
+     chmod -R a+w googletest
+     ln -s ../googletest gmock/gtest
+     '')
+    + lib.optionalString stdenv.isDarwin ''
+      substituteInPlace src/google/protobuf/testing/googletest.cc \
+      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
+      '';
 
+  nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
-  configureFlags = if buildProtobuf == null then [] else [ "--with-protoc=${buildProtobuf}/bin/protoc" ];
 
   enableParallelBuilding = true;
-
   doCheck = true;
 
   dontDisableStatic = true;
 
+  cmakeDir = "../cmake";
+
   meta = {
     description = "Google's data interchange format";
     longDescription =
@@ -48,13 +58,11 @@ mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
         yet extensible format. Google uses Protocol Buffers for almost all of
         its internal RPC protocols and file formats.
       '';
-    license = stdenv.lib.licenses.bsd3;
-    platforms = stdenv.lib.platforms.unix;
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
     homepage = "https://developers.google.com/protocol-buffers/";
+    maintainers = [ lib.maintainers.eamsden ];
   };
 
-  passthru.version = version;
-};
-in mkProtobufDerivation(if (stdenv.buildPlatform != stdenv.hostPlatform)
-                        then (mkProtobufDerivation null buildPackages.stdenv)
-                        else null) stdenv
+}
+
diff --git a/pkgs/development/libraries/protobuf/protobuf-3.6-cmake-versionrc.patch b/pkgs/development/libraries/protobuf/protobuf-3.6-cmake-versionrc.patch
new file mode 100644
index 000000000000..a52cea5097fa
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/protobuf-3.6-cmake-versionrc.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/protoc.cmake b/cmake/protoc.cmake
+index 9bf6f5a92..6c579f61e 100644
+--- a/cmake/protoc.cmake
++++ b/cmake/protoc.cmake
+@@ -2,6 +2,8 @@ set(protoc_files
+   ${protobuf_source_dir}/src/google/protobuf/compiler/main.cc
+ )
+ 
++configure_file(${protobuf_source_dir}/cmake/version.rc.in ${CMAKE_CURRENT_BINARY_DIR}/version.rc)
++
+ set(protoc_rc_files
+   ${CMAKE_CURRENT_BINARY_DIR}/version.rc
+ )
diff --git a/pkgs/development/libraries/protobuf/protobuf-cmake.patch b/pkgs/development/libraries/protobuf/protobuf-cmake.patch
new file mode 100644
index 000000000000..c835e3787b1f
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/protobuf-cmake.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/install.cmake b/cmake/install.cmake
+index 9b2ae93cf..cef1f5c00 100644
+--- a/cmake/install.cmake
++++ b/cmake/install.cmake
+@@ -137,7 +137,7 @@ install(EXPORT protobuf-targets
+   NAMESPACE protobuf::
+   COMPONENT protobuf-export)
+ 
+-install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_INSTALL_CMAKEDIR}/
++install(DIRECTORY ${CMAKE_INSTALL_CMAKEDIR}/
+   DESTINATION "${CMAKE_INSTALL_CMAKEDIR}"
+   COMPONENT protobuf-export
+   PATTERN protobuf-targets.cmake EXCLUDE
