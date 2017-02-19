From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix: backets on conditionals
Date: Sun, 19 Feb 2017 00:09:12 +0000
Message-ID: <22973.patch.a8528bc5ed2c@nixpkgs.nixlore.dev>
In-Reply-To: <22973@nixpkgs.nixlore.dev>
References: <22973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22973/commits/a8528bc5ed2cb67219e05b57a43baf9a7e8f04a5
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/e2fsprogs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index a2a67f9597ee..739b7e7c9757 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -19,12 +19,12 @@ stdenv.mkDerivation rec {
     '';
   };
 
-  configureFlags = [
-    (if stdenv.isLinux then "--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"
+  configureFlags = 
+    if stdenv.isLinux then ["--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"
     # libuuid, libblkid, uuidd and fsck are in util-linux-ng (the "libuuid" dependency).
-    "--disable-libuuid" "--disable-uuidd" "--disable-libblkid" "--disable-fsck"
-    else "--enable-libuuid --disable-e2initrd-helper")
-  ];
+    "--disable-libuuid" "--disable-uuidd" "--disable-libblkid" "--disable-fsck"]
+    else ["--enable-libuuid --disable-e2initrd-helper"]
+  ;
 
   # hacky way to make it install *.pc
   postInstall = ''
