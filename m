From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prelink: Switch to version with extra cross features
Date: Wed, 20 May 2020 00:57:50 +0000
Message-ID: <88222.patch.cc99eefd67ec@nixpkgs.nixlore.dev>
In-Reply-To: <88222@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222/commits/cc99eefd67ecda218742c1c5bfb47dc72927965c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from the Yocto Project, and contains maintainence to the
original work + newer cross features. (There separate brances for each
to distinguish.)
---
 .../tools/misc/prelink/default.nix            | 38 +++++++++++++------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
index 5d7ca75de322..c6c636cfba78 100644
--- a/pkgs/development/tools/misc/prelink/default.nix
+++ b/pkgs/development/tools/misc/prelink/default.nix
@@ -1,23 +1,37 @@
-{ stdenv, fetchurl, libelf }:
+{ stdenv, fetchgit, autoreconfHook
+, libelf, libiberty
+}:
 
-let
-  version = "20130503";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "prelink";
-  inherit version;
+  version = "2019-6-24-" + stdenv.lib.substring 0 7 src.rev;
+
+  src = fetchgit {
+    url = "https://git.yoctoproject.org/git/prelink-cross";
+    branchName = "cross_prelink";
+    rev = "f9975537dbfd9ade0fc813bd5cf5fcbe41753a37";
+    sha256 = "15x1p6x9wndbjqaajhmg5nd4rcg805blixwm0l0jaiqbi9kfiprv";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
 
   buildInputs = [
-    libelf stdenv.cc.libc (stdenv.lib.getOutput "static" stdenv.cc.libc)
+    stdenv.cc.libc (stdenv.lib.getOutput "static" stdenv.cc.libc)
+    libelf libiberty
   ];
 
-  src = fetchurl {
-    url = "https://people.redhat.com/jakub/prelink/prelink-${version}.tar.bz2";
-    sha256 = "1w20f6ilqrz8ca51qhrn1n13h7q1r34k09g33d6l2vwvbrhcffb3";
-  };
+  # There are some failures to investigate
+  doCheck = false;
+
+  preCheck = ''
+    patchShebangs --build testsuite
+  '';
 
   meta = {
-    homepage = "https://people.redhat.com/jakub/prelink/";
+    homepage = "https://wiki.yoctoproject.org/wiki/Cross-Prelink";
+    #homepage = "https://people.redhat.com/jakub/prelink/";
     license = "GPL";
     description = "ELF prelinking utility to speed up dynamic linking";
     platforms = stdenv.lib.platforms.linux;
