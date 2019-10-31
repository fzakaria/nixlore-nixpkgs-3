From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] WIP: aws-*: Allow windows builds
Date: Thu, 31 Oct 2019 13:31:22 +0000
Message-ID: <72366.patch.5a315d6029cf@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/5a315d6029cf5835444355d8dc04b22cc5d68c47
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/aws-c-common/default.nix            |  8 +++++++-
 .../libraries/aws-c-common/no-fpic.patch          | 14 ++++++++++++++
 .../libraries/aws-c-event-stream/default.nix      |  2 +-
 .../libraries/aws-checksums/default.nix           |  8 +++++++-
 .../libraries/aws-checksums/no-fpic.patch         | 15 +++++++++++++++
 .../development/libraries/aws-sdk-cpp/default.nix |  2 +-
 6 files changed, 45 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/aws-c-common/no-fpic.patch
 create mode 100644 pkgs/development/libraries/aws-checksums/no-fpic.patch

diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
index 988a27a58789..7530b39bb5b5 100644
--- a/pkgs/development/libraries/aws-c-common/default.nix
+++ b/pkgs/development/libraries/aws-c-common/default.nix
@@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-NH66WAOqAaMm/IIu8L5R7CUFhX56yTLH7mPY1Q4jDC4=";
   };
 
+  # It disables it with MSVC, but CMake doesn't realize that clang for windows,
+  # even with gcc-style flags, has the same semantic restrictions.
+  patches = stdenv.lib.optional
+    (stdenv.hostPlatform.isWindows && stdenv.hostPlatform.useLLVM or false)
+    ./no-fpic.patch;
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
@@ -31,7 +37,7 @@ stdenv.mkDerivation rec {
     description = "AWS SDK for C common core";
     homepage = "https://github.com/awslabs/aws-c-common";
     license = licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ orivej eelco r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-common/no-fpic.patch b/pkgs/development/libraries/aws-c-common/no-fpic.patch
new file mode 100644
index 000000000000..326c831c2138
--- /dev/null
+++ b/pkgs/development/libraries/aws-c-common/no-fpic.patch
@@ -0,0 +1,14 @@
+diff --git a/nix/store/b1hnbvv9zn3fh1iyhb5xmhw8jpjj241x-source/cmake/AwsCFlags.cmake b/AwsCFlags.cmake
+index 5ceb11cf106..c2ba65546d8 100644
+--- a/cmake/AwsCFlags.cmake
++++ b/cmake/AwsCFlags.cmake
+@@ -64,9 +64,6 @@ function(aws_set_common_properties target)
+         # Avoid exporting symbols we don't intend to export
+         list(APPEND AWS_C_FLAGS -fvisibility=hidden)
+ 
+-        # Always enable position independent code, since this code will always end up in a shared lib
+-        list(APPEND AWS_C_FLAGS -fPIC)
+-
+     endif()
+ 
+     check_include_file(stdint.h HAS_STDINT)
diff --git a/pkgs/development/libraries/aws-c-event-stream/default.nix b/pkgs/development/libraries/aws-c-event-stream/default.nix
index b6468a8dae0a..0480caa33773 100644
--- a/pkgs/development/libraries/aws-c-event-stream/default.nix
+++ b/pkgs/development/libraries/aws-c-event-stream/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "C99 implementation of the vnd.amazon.eventstream content-type";
     homepage = "https://github.com/awslabs/aws-c-event-stream";
     license = licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ orivej eelco ];
   };
 }
diff --git a/pkgs/development/libraries/aws-checksums/default.nix b/pkgs/development/libraries/aws-checksums/default.nix
index 75b26695e2f2..8afd0e0522d9 100644
--- a/pkgs/development/libraries/aws-checksums/default.nix
+++ b/pkgs/development/libraries/aws-checksums/default.nix
@@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-fXu7GI2UR9QiBGP2n2pEFRjz9ZwA+BAK9zxhNnoYWt4=";
   };
 
+  # It disables it with MSVC, but CMake doesn't realize that clang for windows,
+  # even with gcc-style flags, has the same semantic restrictions.
+  patches = stdenv.lib.optional
+    (stdenv.hostPlatform.isWindows && stdenv.hostPlatform.useLLVM or false)
+    ./no-fpic.patch;
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ aws-c-common ];
@@ -24,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "HW accelerated CRC32c and CRC32";
     homepage = "https://github.com/awslabs/aws-checksums";
     license = licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ orivej eelco ];
   };
 }
diff --git a/pkgs/development/libraries/aws-checksums/no-fpic.patch b/pkgs/development/libraries/aws-checksums/no-fpic.patch
new file mode 100644
index 000000000000..19bb8e520b30
--- /dev/null
+++ b/pkgs/development/libraries/aws-checksums/no-fpic.patch
@@ -0,0 +1,15 @@
+diff --git a/nix/store/z3yg9mxc3dhnqrkbz3vwk36b9n52wixz-source/CMakeLists.txt b/CMakeLists.txt
+index 32e11f5c1d7..a7b6f0ed5b6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -83,10 +83,6 @@ if(BUILD_SHARED_LIBS AND WIN32)
+     target_compile_definitions(aws-checksums PRIVATE "-DAWS_CHECKSUMS_EXPORTS")    
+ endif()
+ 
+-if(NOT MSVC)
+-    target_compile_options(aws-checksums PRIVATE -fPIC)
+-endif()
+-
+ if(BUILD_JNI_BINDINGS)
+     find_package(JNI)
+     include_directories(${JNI_INCLUDE_DIRS})
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 7fd7b2fbbdda..b28aa9ff203e 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     description = "A C++ interface for Amazon Web Services";
     homepage = "https://github.com/awslabs/aws-sdk-cpp";
     license = licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ eelco orivej ];
   };
 }
