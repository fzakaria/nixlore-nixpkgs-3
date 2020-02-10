From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] SLURM: added some RDMA-related dependencies
Date: Mon, 10 Feb 2020 22:31:14 +0000
Message-ID: <79771.patch.b83ffe200da5@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/b83ffe200da5f90d036894e857df86346817ce6b
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/computing/slurm/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index 637ac0607db1..a25f3db10599 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -2,10 +2,20 @@
 , python, munge, perl, pam, openssl, zlib
 , ncurses, libmysqlclient, gtk2, lua, hwloc, numactl
 , readline, freeipmi, libssh2, xorg, lz4
+, buildEnv, libibmad, libibumad, pmix, ucx
 # enable internal X11 support via libssh2
 , enableX11 ? true
 }:
 
+let
+
+  ofed = buildEnv {
+    name = "ofed";
+    paths = [ libibmad libibumad ];
+  };
+
+in
+
 stdenv.mkDerivation rec {
   pname = "slurm";
   version = "19.05.5.1";
@@ -37,6 +47,7 @@ stdenv.mkDerivation rec {
     curl python munge perl pam openssl zlib
       libmysqlclient ncurses gtk2 lz4
       lua hwloc numactl readline freeipmi
+      ofed pmix ucx
   ] ++ stdenv.lib.optionals enableX11 [ libssh2 xorg.xauth ];
 
   configureFlags = with stdenv.lib;
@@ -46,6 +57,9 @@ stdenv.mkDerivation rec {
       "--with-munge=${munge}"
       "--with-ssl=${openssl.dev}"
       "--with-zlib=${zlib}"
+      "--with-ofed=${ofed}"
+      "--with-pmix=${pmix}"
+      "--with-ucx=${ucx}"
       "--sysconfdir=/etc/slurm"
     ] ++ (optional (gtk2 == null)  "--disable-gtktest")
       ++ (optional enableX11 "--with-libssh2=${libssh2.dev}")
@@ -57,6 +71,8 @@ stdenv.mkDerivation rec {
     patchShebangs ./doc/man/man2html.py
   '';
 
+  makeFlags = [ "OFED_CPPFLAGS=-I${ofed}/include" ];
+
   postInstall = ''
     rm -f $out/lib/*.la $out/lib/slurm/*.la
   '';
