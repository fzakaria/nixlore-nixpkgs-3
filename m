From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] MORE
Date: Sun, 25 Oct 2026 06:38:06 +0000
Message-ID: <578642.patch.207b18fc5068@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/207b18fc50686c24453316cbbf0cd35ef5c0f1a4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradle-native-platform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gradle-native-platform/package.nix b/pkgs/by-name/gr/gradle-native-platform/package.nix
index e7d3e76255fd..acfa0f7974ae 100644
--- a/pkgs/by-name/gr/gradle-native-platform/package.nix
+++ b/pkgs/by-name/gr/gradle-native-platform/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     JNI_INC="-I$JAVA_HOME/include -I$JAVA_HOME/include/linux"
 
-    $CXX -shared -fPIC -O2 -D_FILE_OFFSET_BITS=64 \
+    $CXX -shared -fPIC -O2 \
       $JNI_INC -Iheaders -Igen-headers -Inative-platform/src/shared/headers \
       native-platform/src/shared/cpp/generic.cpp \
       native-platform/src/shared/cpp/generic_posix.cpp \
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
       native-platform/src/main/cpp/linux.cpp \
       -o jni/libnative-platform.so
 
-    $CXX -shared -fPIC -O2 -D_FILE_OFFSET_BITS=64 \
+    $CXX -shared -fPIC -O2 \
       $JNI_INC -Iheaders -Igen-headers -Inative-platform/src/shared/headers \
       native-platform/src/curses/cpp/curses.cpp \
       -Wl,-rpath,${lib.makeLibraryPath [ ncurses ]} -lncursesw \
