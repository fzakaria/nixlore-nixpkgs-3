From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/80] Cross-compilation for ffmpeg
Date: Thu, 23 May 2019 20:55:27 +0000
Message-ID: <61972.patch.4798566f6811@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/4798566f68113615915e0d2d46f45b751b10f1d5
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fribidi/default.nix    |  8 ++++++++
 pkgs/development/libraries/libvpx/default.nix     | 15 ++++++++++++---
 .../development/python-modules/Cython/default.nix |  2 +-
 .../python-modules/docutils/default.nix           |  5 +++++
 pkgs/development/tools/misc/gdb/default.nix       |  4 +++-
 5 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
index 1603f5f0bd27..b6e5db85982f 100644
--- a/pkgs/development/libraries/fribidi/default.nix
+++ b/pkgs/development/libraries/fribidi/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchurl
+, fetchpatch
 
 , meson
 , mesonBuilder
@@ -22,6 +23,13 @@ stdenv.mkDerivation rec {
     sha256 = "1kp4b1hpx2ky20ixgy2xhj5iygfl7ps5k9kglh1z5i7mhykg4r3a";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/fribidi/fribidi/pull/88.patch";
+      sha256 = "1n4l6333vhbxfckwg101flmvq6bbygg66fjp69ddcjqaqb6gh9k9";
+    })
+  ];
+
   postPatch = ''
     patchShebangs test
   '';
diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
index cd0cc9798fa0..8ea78a47564e 100644
--- a/pkgs/development/libraries/libvpx/default.nix
+++ b/pkgs/development/libraries/libvpx/default.nix
@@ -40,7 +40,9 @@
 
 let
   inherit (stdenv) is64bit isMips isDarwin isCygwin;
-  inherit (stdenv.lib) enableFeature optional optionals;
+  inherit (stdenv.lib) enableFeature optional optionals optionalString;
+
+  isMusl = stdenv.hostPlatform.libc == "musl";
 in
 
 assert vp8DecoderSupport || vp8EncoderSupport || vp9DecoderSupport || vp9EncoderSupport;
@@ -111,7 +113,7 @@ stdenv.mkDerivation rec {
     (enableFeature ontheflyBitpackingSupport "onthefly-bitpacking")
     (enableFeature errorConcealmentSupport "error-concealment")
     # Shared libraries are only supported on ELF platforms
-    (if isDarwin || isCygwin then
+    (if isDarwin || isCygwin || isMusl then
        "--enable-static --disable-shared"
      else
        "--disable-static --enable-shared")
@@ -163,7 +165,14 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  postInstall = ''moveToOutput bin "$bin" '';
+  postInstall = if examplesSupport
+                then ''moveToOutput bin "$bin" ''
+                else ''
+                  mkdir -p "$bin"
+                  mkdir -p "$out"
+                  touch "$bin"/.keep
+                  touch "$out"/.keep
+                '';
 
   meta = with stdenv.lib; {
     description = "WebM VP8/VP9 codec SDK";
diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index 53e9ec270acf..72455013c70c 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -38,7 +38,7 @@ in buildPythonPackage rec {
   checkInputs = [
     numpy ncurses
   ];
-  buildInputs = [ glibcLocales gdb ];
+  buildInputs = [ glibcLocales ]; # gdb ];
   LC_ALL = "en_US.UTF-8";
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index c31cfceebbaa..762e5e2009ce 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     ${python.interpreter} test/alltests.py
   '';
 
+  preFixup = ''
+    mkdir -p $out/bin/__pycache__
+    set +x
+  '';
+
   # Create symlinks lacking a ".py" suffix, many programs depend on these names
   postFixup = ''
     (cd $out/bin && for f in *.py; do
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index a60a77bed30b..ff8d2a965045 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -2,13 +2,13 @@
 
 # Build time
 , fetchurl, pkgconfig, perl, texinfo, setupDebugInfoDirs
+, buildPackages
 
 # Run time
 , ncurses, readline, gmp, mpfr, expat, zlib, dejagnu
 
 , pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python ? null
 , guile ? null
-
 }:
 
 let
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
   patches = [ ./debug-info-from-env.patch ]
     ++ stdenv.lib.optional stdenv.isDarwin ./darwin-target-match.patch;
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [ pkgconfig texinfo perl setupDebugInfoDirs ];
 
   buildInputs = [ ncurses readline gmp mpfr expat zlib guile ]
