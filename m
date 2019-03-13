From: "Pedro Pombeiro" <pombeirp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appimagekit: fix usage of `file` so it works on NixOS
Date: Wed, 13 Mar 2019 16:47:36 +0000
Message-ID: <57591.patch.5a67eac2591b@nixpkgs.nixlore.dev>
In-Reply-To: <57591@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591/commits/5a67eac2591b632c9a67a2f07d4a3c8020b1a8c2
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/appimagekit/default.nix      |  2 +-
 pkgs/tools/package-management/appimagekit/nix.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
index 2c389c144b1e..a5a98f6e0eca 100644
--- a/pkgs/tools/package-management/appimagekit/default.nix
+++ b/pkgs/tools/package-management/appimagekit/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub
 , pkgconfig, cmake, autoconf, automake, libtool
-, wget, xxd, desktop-file-utils
+, wget, xxd, desktop-file-utils, file
 , glib, zlib, cairo, openssl, fuse, xz, squashfuse, inotify-tools, libarchive
 , squashfsTools
 , gtest
diff --git a/pkgs/tools/package-management/appimagekit/nix.patch b/pkgs/tools/package-management/appimagekit/nix.patch
index 9725cef5ba7d..33b311ae492b 100644
--- a/pkgs/tools/package-management/appimagekit/nix.patch
+++ b/pkgs/tools/package-management/appimagekit/nix.patch
@@ -172,3 +172,16 @@ index cf5fd5c..4f48dbc 100644
  #include "shared.h"
  
  #if HAVE_LIBARCHIVE3 == 1 // CentOS
+diff --git a/src/appimagetool.c b/src/appimagetool.c
+index 69beaa1..b797ae6 100644
+--- a/src/appimagetool.c
++++ b/src/appimagetool.c
+@@ -348,7 +345,7 @@ void extract_arch_from_text(gchar *archname, const gchar* sourcename, bool* arch
+ void guess_arch_of_file(const gchar *archfile, bool* archs) {
+     char line[PATH_MAX];
+     char command[PATH_MAX];
+-    sprintf(command, "/usr/bin/file -L -N -b %s", archfile);
++    sprintf(command, "file -L -N -b %s", archfile);
+     FILE* fp = popen(command, "r");
+     if (fp == NULL)
+         die("Failed to run file command");
