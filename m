From: =?utf-8?q?Teo_Klestrup_R=C3=B6ijezon?= <teo@nullable.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libguestfs: Added JDK dependency
Date: Tue, 09 Jan 2018 10:41:57 +0000
Message-ID: <33642.patch.e74f61f30d5b@nixpkgs.nixlore.dev>
In-Reply-To: <33642@nixpkgs.nixlore.dev>
References: <33642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33642/commits/e74f61f30d5b5c72b6bce01051e4aa77c8d73ec8
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required with the current set of configure flags
---
 pkgs/development/libraries/libguestfs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index bfdd0cf8fd74..deb3dc9d06a7 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -2,7 +2,7 @@
 , ncurses, cpio, gperf, perl, cdrkit, flex, bison, qemu, pcre, augeas, libxml2
 , acl, libcap, libcap_ng, libconfig, systemd, fuse, yajl, libvirt, hivex
 , gmp, readline, file, libintlperl, GetoptLong, SysVirt, numactl, xen, libapparmor
-, getopt, perlPackages, ocamlPackages }:
+, getopt, perlPackages, ocamlPackages, jdk }:
 
 stdenv.mkDerivation rec {
   name = "libguestfs-${version}";
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     cdrkit flex bison qemu pcre augeas libxml2 acl libcap libcap_ng libconfig
     systemd fuse yajl libvirt gmp readline file hivex libintlperl GetoptLong
     SysVirt numactl xen libapparmor getopt perlPackages.ModuleBuild
+    jdk
   ] ++ (with ocamlPackages; [ ocaml findlib ocamlbuild ocaml_libvirt ocaml_gettext ounit ]);
 
   prePatch = ''
