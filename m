From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-manpages: init
Date: Mon, 16 Mar 2020 11:05:03 +0000
Message-ID: <82720.patch.39f87ef79b0f@nixpkgs.nixlore.dev>
In-Reply-To: <82720@nixpkgs.nixlore.dev>
References: <82720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82720/commits/39f87ef79b0fb6dd8d95baf3e3970ba37092fee1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix                         | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 4eb531f59a8d..79bc06ae795d 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -8,6 +8,7 @@
 , useNcurses ? false, ncurses
 , useQt4 ? false, qt4
 , withQt5 ? false, qtbase
+, enableManpages ? false, sphinx ? null
 }:
 
 assert withQt5 -> useQt4 == false;
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
 
   ] ++ lib.optional stdenv.isCygwin ./3.2.2-cygwin.patch;
 
-  outputs = [ "out" ];
+  outputs = [ "out" ] ++ lib.optional enableManpages "man";
   setOutputFlags = false;
 
   setupHook = ./setup-hook.sh;
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
     [ setupHook pkgconfig ]
     ++ lib.optionals useSharedLibraries [ bzip2 curl expat libarchive xz zlib libuv rhash ]
     ++ lib.optional useNcurses ncurses
+    ++ lib.optional enableManpages sphinx
     ++ lib.optional useQt4 qt4
     ++ lib.optional withQt5 qtbase;
 
@@ -71,6 +73,7 @@ stdenv.mkDerivation rec {
     "--docdir=share/doc/${pname}${version}"
   ] ++ (if useSharedLibraries then [ "--no-system-jsoncpp" "--system-libs" ] else [ "--no-system-libs" ]) # FIXME: cleanup
     ++ lib.optional (useQt4 || withQt5) "--qt-gui"
+    ++ lib.optional enableManpages "--sphinx-man"
     ++ [
     "--"
     # We should set the proper `CMAKE_SYSTEM_NAME`.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57830fcea6f4..6862931640b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9971,6 +9971,9 @@ in
   cmake_2_8 = callPackage ../development/tools/build-managers/cmake/2.8.nix { };
 
   cmake = libsForQt5.callPackage ../development/tools/build-managers/cmake { };
+  cmake-manpages = cmake.override {
+    enableManpages = true; inherit (python3Packages) sphinx;
+  };
 
   cmakeCurses = cmake.override { useNcurses = true; };
 
