From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] slurm: rdma-core is the better ofed after all
Date: Mon, 10 Feb 2020 22:31:17 +0000
Message-ID: <79771.patch.cdd2985320de@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/cdd2985320de725318929ea0d7208f91c8aff19b
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/computing/slurm/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index a25f3db10599..2b5a48a66f5a 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -2,20 +2,11 @@
 , python, munge, perl, pam, openssl, zlib
 , ncurses, libmysqlclient, gtk2, lua, hwloc, numactl
 , readline, freeipmi, libssh2, xorg, lz4
-, buildEnv, libibmad, libibumad, pmix, ucx
+, pmix, rdma-core, ucx
 # enable internal X11 support via libssh2
 , enableX11 ? true
 }:
 
-let
-
-  ofed = buildEnv {
-    name = "ofed";
-    paths = [ libibmad libibumad ];
-  };
-
-in
-
 stdenv.mkDerivation rec {
   pname = "slurm";
   version = "19.05.5.1";
@@ -47,7 +38,7 @@ stdenv.mkDerivation rec {
     curl python munge perl pam openssl zlib
       libmysqlclient ncurses gtk2 lz4
       lua hwloc numactl readline freeipmi
-      ofed pmix ucx
+      pmix rdma-core ucx
   ] ++ stdenv.lib.optionals enableX11 [ libssh2 xorg.xauth ];
 
   configureFlags = with stdenv.lib;
@@ -57,7 +48,7 @@ stdenv.mkDerivation rec {
       "--with-munge=${munge}"
       "--with-ssl=${openssl.dev}"
       "--with-zlib=${zlib}"
-      "--with-ofed=${ofed}"
+      "--with-ofed=${rdma-core}"
       "--with-pmix=${pmix}"
       "--with-ucx=${ucx}"
       "--sysconfdir=/etc/slurm"
@@ -71,8 +62,6 @@ stdenv.mkDerivation rec {
     patchShebangs ./doc/man/man2html.py
   '';
 
-  makeFlags = [ "OFED_CPPFLAGS=-I${ofed}/include" ];
-
   postInstall = ''
     rm -f $out/lib/*.la $out/lib/slurm/*.la
   '';
