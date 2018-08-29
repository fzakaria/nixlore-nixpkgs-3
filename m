From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nfs-utils: simplify code using placeholders
Date: Wed, 29 Aug 2018 13:01:59 +0000
Message-ID: <45748.patch.037d27ed0043@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748/commits/037d27ed00435d6962c4eb9275466ccc4d2fbe77
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nfs-utils/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index fa5fabdb3c48..f67663b31061 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -38,11 +38,9 @@ in stdenv.mkDerivation rec {
     [ "--enable-gss"
       "--with-statedir=/var/lib/nfs"
       "--with-krb5=${kerberosEnv}"
-      "--with-systemd=$(out)/etc/systemd/system"
+      "--with-systemd=${placeholder "out"}/etc/systemd/system"
       "--enable-libmount-mount"
-      # need an absolute path to lib output here.
-      # TODO: use ${placeholder lib} when nix 1.1 is no longer supported
-      "--with-pluginpath=@lib@/lib/libnfsidmap" # this installs libnfsidmap
+      "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
     ]
     ++ lib.optional (stdenv ? glibc) "--with-rpcgen=${stdenv.glibc.bin}/bin/rpcgen";
 
@@ -75,11 +73,6 @@ in stdenv.mkDerivation rec {
       sed '1i#include <stdint.h>' -i support/nsm/rpc.c
     '';
 
-  # TODO: remove when placeholders are allowed (see configureFlags)
-  postConfigure = ''
-    substituteInPlace support/include/config.h --replace '@lib@' "$lib"
-  '';
-
   makeFlags = [
     "sbindir=$(out)/bin"
     "generator_dir=$(out)/etc/systemd/system-generators"
