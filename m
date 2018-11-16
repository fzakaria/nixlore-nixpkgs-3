From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] elfutils: Add support for pax flags, at least don't error if present.
Date: Fri, 16 Nov 2018 14:18:10 +0000
Message-ID: <50456.patch.36beafee61dd@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456/commits/36beafee61dd23b23f593e886e584b6443c44c28
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests now pass!
---
 pkgs/development/tools/misc/elfutils/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index 98a0d329ecde..9dfb6f6a78aa 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, m4, zlib, bzip2, bison, flex, gettext, xz, setupDebugInfoDirs }:
+{ lib, stdenv, fetchurl, fetchpatch, m4, zlib, bzip2, bison, flex, gettext, xz, setupDebugInfoDirs }:
 
 # TODO: Look at the hardcoded paths to kernel, modules etc.
 stdenv.mkDerivation rec {
@@ -10,7 +10,15 @@ stdenv.mkDerivation rec {
     sha256 = "0nx6nzbk0rw3pxbzxsfvrjjh37hibzd2gjz5bb8wccpf85ar5vzp";
   };
 
-  patches = [ ./debug-info-from-env.patch ];
+  patches = [
+    ./debug-info-from-env.patch
+    (fetchpatch {
+      name = "support-pax-flags.patch";
+      url = https://115100.bugs.gentoo.org/attachment.cgi?id=74902;
+      sha256 = "06gmpp0mi0i82gi5qpl33a9jai3048s19rd4j9y3crixb3cqbpdh";
+      extraPrefix = "";
+    })
+  ];
 
   postPatch = ''
     patchShebangs tests
