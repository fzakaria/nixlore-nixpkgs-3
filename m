From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] colord-kde: fix build
Date: Thu, 10 Mar 2016 23:03:07 +0000
Message-ID: <13823.patch.4ebc7f74f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <13823@nixpkgs.nixlore.dev>
References: <13823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13823/commits/4ebc7f74f7b80a44218bbc272c4d4b9350efac6b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/colord-kde/default.nix                   | 3 +++
 pkgs/tools/misc/colord-kde/fix_check_include_files.patch | 9 +++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/tools/misc/colord-kde/fix_check_include_files.patch

diff --git a/pkgs/tools/misc/colord-kde/default.nix b/pkgs/tools/misc/colord-kde/default.nix
index 606595f46057..52e1845b300f 100644
--- a/pkgs/tools/misc/colord-kde/default.nix
+++ b/pkgs/tools/misc/colord-kde/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ colord libX11 libXrandr lcms2 kdelibs ];
 
+  patches = [ ./fix_check_include_files.patch ];
+  patchFlags = [ "-p0" ];
+
   enableParallelBuilding = true;
 
   meta = {
diff --git a/pkgs/tools/misc/colord-kde/fix_check_include_files.patch b/pkgs/tools/misc/colord-kde/fix_check_include_files.patch
new file mode 100644
index 000000000000..16d14a6a647a
--- /dev/null
+++ b/pkgs/tools/misc/colord-kde/fix_check_include_files.patch
@@ -0,0 +1,9 @@
+--- CMakeLists.txt.orig	2013-05-01 05:04:34.000000000 +1000
++++ CMakeLists.txt	2015-12-10 20:43:51.351800988 +1100
+@@ -9,6 +9,7 @@
+ include(FindPkgConfig)
+ include(KDE4Defaults)
++include(CheckIncludeFiles)
+ include(ConfigureChecks.cmake)
+ 
+ message(STATUS "X randr is required, found: " ${XRANDR_1_3_FOUND})
\ No newline at end of file
