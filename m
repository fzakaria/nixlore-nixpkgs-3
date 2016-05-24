From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve slurm job scheduler packaging
Date: Tue, 24 May 2016 16:27:22 +0000
Message-ID: <15673.patch.aaf728e38eac@nixpkgs.nixlore.dev>
In-Reply-To: <15673@nixpkgs.nixlore.dev>
References: <15673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15673/commits/aaf728e38eacb4f5f1e1d3203c0d07001db1f915
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    - add support for numa and hwloc
    - add support for lua scripting module
    - make slurm compatible with system configuration by default, in case of  Nix used
      as a side package manager (tested on redhat)
    - strip the libtool generated files
---
 pkgs/servers/computing/slurm/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index 04eccf0c5d7c..bbe3bf7dac9b 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, curl, python, munge, perl, pam, openssl,
-  ncurses, mysql, gtk }:
+  ncurses, mysql, gtk, lua, hwloc, numactl }:
 
 stdenv.mkDerivation rec {
   name = "slurm-llnl-${version}";
@@ -10,11 +10,13 @@ stdenv.mkDerivation rec {
     sha256 = "05si1cn7zivggan25brsqfdw0ilvrlnhj96pwv16dh6vfkggzjr1";
   };
 
-  buildInputs = [ pkgconfig curl python munge perl pam openssl mysql.lib ncurses gtk ];
+  buildInputs = [ pkgconfig curl python munge perl pam openssl mysql.lib 
+		  ncurses gtk lua hwloc numactl ];
 
   configureFlags =
     [ "--with-munge=${munge}"
       "--with-ssl=${openssl.dev}"
+      "--sysconfdir=/etc/slurm"
     ] ++ stdenv.lib.optional (gtk == null)  "--disable-gtktest";
 
   preConfigure = ''
@@ -22,6 +24,12 @@ stdenv.mkDerivation rec {
     substituteInPlace ./doc/man/man2html.py --replace "/usr/bin/env python" "${python.interpreter}"
   '';
 
+  postInstall = ''
+	# remove libtool files
+        rm -f $out/lib/*.la
+        rm -f $out/lib/slurm/*.la
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://www.schedmd.com/;
     description = "Simple Linux Utility for Resource Management";
