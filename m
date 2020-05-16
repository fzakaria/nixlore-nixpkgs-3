From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] otpgen: init at 97c7aa
Date: Sat, 16 May 2020 10:18:58 +0000
Message-ID: <87935.patch.9c7dcca4f4f2@nixpkgs.nixlore.dev>
In-Reply-To: <87935@nixpkgs.nixlore.dev>
References: <87935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87935/commits/9c7dcca4f4f272ad5c02389b8d86a1a06ea448bd
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/otpgen/cmakelists.patch   | 19 +++++++++
 .../security/otpgen/core-cmake-cxx.patch      | 13 ++++++
 pkgs/tools/security/otpgen/default.nix        | 42 +++++++++++++++++++
 .../otpgen/migration-cmakelists.patch         | 11 +++++
 4 files changed, 85 insertions(+)
 create mode 100644 pkgs/tools/security/otpgen/cmakelists.patch
 create mode 100644 pkgs/tools/security/otpgen/core-cmake-cxx.patch
 create mode 100644 pkgs/tools/security/otpgen/default.nix
 create mode 100644 pkgs/tools/security/otpgen/migration-cmakelists.patch

diff --git a/pkgs/tools/security/otpgen/cmakelists.patch b/pkgs/tools/security/otpgen/cmakelists.patch
new file mode 100644
index 000000000000..3e42f9d48ad9
--- /dev/null
+++ b/pkgs/tools/security/otpgen/cmakelists.patch
@@ -0,0 +1,19 @@
+--- a/CMakeLists.txt	2020-05-14 18:14:52.906361736 +0200
++++ b/CMakeLists.txt	2020-05-14 18:39:08.167914976 +0200
+@@ -42,12 +42,14 @@
+ set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} -O3 -DNDEBUG")
+ set(CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE} -O3 -DNDEBUG")
+ 
+-set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} -rpath -fPIC")
+-set(CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE} -rpath -fPIC")
++set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE}")
++set(CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE}")
+ 
+ set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} -Wno-unused-command-line-argument")
+ set(CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE} -Wno-unused-command-line-argument")
+ 
++set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -lpthread")
++
+ # Debug mode flags
+ if ("${CMAKE_BUILD_TYPE}" STREQUAL "Debug")
+     message(STATUS "Building with development commands.")
diff --git a/pkgs/tools/security/otpgen/core-cmake-cxx.patch b/pkgs/tools/security/otpgen/core-cmake-cxx.patch
new file mode 100644
index 000000000000..ed64fbc3e9c5
--- /dev/null
+++ b/pkgs/tools/security/otpgen/core-cmake-cxx.patch
@@ -0,0 +1,13 @@
+diff --git a/Source/Core/CMakeLists.txt b/Source/Core/CMakeLists.txt
+index 78f78c5..f3f35e6 100644
+--- a/Source/Core/CMakeLists.txt
++++ b/Source/Core/CMakeLists.txt
+@@ -34,7 +34,7 @@ if (BUNDLED_CRYPTOPP)
+ else()
+     find_package(PkgConfig)
+ 
+-    pkg_check_modules(CRYPTOPP REQUIRED libcrypto++)
++    pkg_check_modules(CRYPTOPP REQUIRED libcryptopp)
+     target_include_directories("CoreLib" PRIVATE "${CRYPTOPP_INCLUDEDIR}")
+     target_link_libraries("CoreLib" ${CRYPTOPP_LDFLAGS})
+ endif()
diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
new file mode 100644
index 000000000000..620c2c6c3ccd
--- /dev/null
+++ b/pkgs/tools/security/otpgen/default.nix
@@ -0,0 +1,42 @@
+{ 
+  pkgs ? import <nixpkgs> {}
+  , lib ? pkgs.lib
+  , stdenv ? pkgs.stdenv
+  , makeWrapper ? pkgs.makeWrapper
+  , fetchFromGitHub ? pkgs.fetchFromGitHub
+  , fakeSha256 ? pkgs.lib.fakeSha256
+  , cmake ? pkgs.cmake
+  , pkg-config ? pkgs.pkg-config
+  , cryptopp ? pkgs.cryptopp
+  , qtbase ? pkgs.qt5.qtbase
+}:
+
+stdenv.mkDerivation {
+
+  name = "OTPGen";
+
+  meta = {
+    description = "MULTI-PURPOSE OTP TOKEN GENERATOR WRITTEN IN C++ AND QT WITH ENCRYPTION AND SYSTEM TRAY ICON. SUPPORTS TOTP, HOTP, AUTHY AND STEAM AND CUSTOM DIGIT LENGTHS AND PERIODS.";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/magiruuvelvet/OTPGen";
+    maintainers = [ "Scott Hamilton <sgn'dot'hamilton'at'protonmail'dot'com>" ];
+    priority = "10";
+    timeout = 3600;
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+  nativeBuildInputs = [ cmake  ];
+  buildInputs = [ cryptopp qtbase ];
+  depsBuildBuild = [ pkg-config  ];
+
+  src = fetchFromGitHub {
+    owner = "magiruuvelvet";
+    repo = "OTPGen";
+    rev = "97c7aabfe618c174da5b2ab3bf62e828e3d1798f";
+    sha256 = "sha256:0nlhjkmr5a8ivpbk1hys6zkrbrbs1kghsimzfw9z59ymnk9k10ll";
+  };
+
+  cmakeFlags = [ "-DBUILD_MIGRATION_TOOL=ON" ];
+
+  patches = [ ./core-cmake-cxx.patch ./migration-cmakelists.patch ./cmakelists.patch ];
+}
diff --git a/pkgs/tools/security/otpgen/migration-cmakelists.patch b/pkgs/tools/security/otpgen/migration-cmakelists.patch
new file mode 100644
index 000000000000..2fc0b4864008
--- /dev/null
+++ b/pkgs/tools/security/otpgen/migration-cmakelists.patch
@@ -0,0 +1,11 @@
+--- a/Source/MigrationTool/CMakeLists.txt	2020-05-14 18:14:53.243364585 +0200
++++ b/Source/MigrationTool/CMakeLists.txt	2020-05-14 19:03:31.856907182 +0200
+@@ -28,7 +28,7 @@
+ else()
+     find_package(PkgConfig)
+ 
+-    pkg_check_modules(CRYPTOPP REQUIRED libcrypto++)
++    pkg_check_modules(CRYPTOPP REQUIRED libcryptopp)
+     target_include_directories("MigrationTool" PRIVATE "${CRYPTOPP_INCLUDEDIR}")
+     target_link_libraries("MigrationTool" ${CRYPTOPP_LDFLAGS})
+ endif()
