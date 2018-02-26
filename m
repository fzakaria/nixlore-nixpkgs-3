From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e2fsprogs: 1.43.8 -> 1.43.9
Date: Mon, 26 Feb 2018 04:37:15 +0000
Message-ID: <35624.patch.e922d4678e7b@nixpkgs.nixlore.dev>
In-Reply-To: <35624@nixpkgs.nixlore.dev>
References: <35624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35624/commits/e922d4678e7b9f57aef5d8d1e037d53009f087cf
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/lsattr -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/lsattr -v` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/debugfs -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/dumpe2fs -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e2fsck -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt -h` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt --help` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt help` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/mke2fs -V` and found version 1.43.9
- found 1.43.9 with grep in /nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin
- found 1.43.9 in filename of file in /nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin
---
 pkgs/tools/filesystems/e2fsprogs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index 6326cda35397..62eab06c387c 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -1,11 +1,11 @@
 { stdenv, buildPackages, fetchurl, pkgconfig, libuuid, gettext, texinfo }:
 
 stdenv.mkDerivation rec {
-  name = "e2fsprogs-1.43.8";
+  name = "e2fsprogs-1.43.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/e2fsprogs/${name}.tar.gz";
-    sha256 = "1pn33rap3lcjm3gx07pmgyhx4j634gja63phmi4g5dq8yj0z8ciz";
+    sha256 = "15rqvkzylqqckshfy7vmk15k7wds2rh3k1pwrkrs684p3g0gzq2v";
   };
 
   outputs = [ "bin" "dev" "out" "man" "info" ];
