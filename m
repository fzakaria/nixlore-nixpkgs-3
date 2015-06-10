From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Samba: fix missing dependencies for building sambaFull and wrap python scripts
Date: Wed, 10 Jun 2015 14:26:43 +0000
Message-ID: <8269.patch.765c76fec153@nixpkgs.nixlore.dev>
In-Reply-To: <8269@nixpkgs.nixlore.dev>
References: <8269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8269/commits/765c76fec153533d70f00ca8e661280fe61947bc
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix      | 15 +++++++++++----
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 269ba2ec186f..88ad9507481c 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, python, pkgconfig, perl, libxslt, docbook_xsl
+{ lib, stdenv, fetchurl, pythonPackages, pkgconfig, perl, libxslt, docbook_xsl
 , docbook_xml_dtd_42, docbook_xml_dtd_45, readline, talloc, ntdb, tdb, tevent
 , ldb, popt, iniparser, libbsd, libarchive, libiconv, gettext
 , kerberos, zlib, openldap, cups, pam, avahi, acl, libaio, fam, libceph, glusterfs
-, gnutls, libgcrypt, libgpgerror
+, gnutls, libgcrypt, libgpgerror, nss_wrapper, socket_wrapper, uid_wrapper, subunit
 , ncurses, libunwind, libibverbs, librdmacm, systemd
 
 , enableKerberos ? false
@@ -32,12 +32,13 @@ stdenv.mkDerivation rec {
     ] ++ stdenv.lib.optional enableKerberos ./4.x-heimdal-compat.patch;
 
   buildInputs =
-    [ python pkgconfig perl libxslt docbook_xsl docbook_xml_dtd_42 /*
+    [ pythonPackages.python pkgconfig perl libxslt docbook_xsl docbook_xml_dtd_42 /*
       docbook_xml_dtd_45 */ readline talloc ntdb tdb tevent ldb popt iniparser
       libbsd libarchive zlib acl fam libiconv gettext libunwind
+      pythonPackages.wrapPython
     ]
     ++ optionals stdenv.isLinux [ libaio pam systemd ]
-    ++ optional enableKerberos kerberos
+    ++ optionals enableKerberos [ kerberos nss_wrapper socket_wrapper uid_wrapper subunit ]
     ++ optionals (enableInfiniband && stdenv.isLinux) [ libibverbs librdmacm ]
     ++ optional enableLDAP openldap
     ++ optional (enablePrinting && stdenv.isLinux) cups
@@ -47,6 +48,10 @@ stdenv.mkDerivation rec {
     ++ optional (enableCephFS && stdenv.isLinux) libceph
     ++ optional (enableGlusterFS && stdenv.isLinux) glusterfs;
 
+  pythonPath =
+    [ talloc ldb tdb ntdb
+    ];
+
   postPatch = ''
     # Removes absolute paths in scripts
     sed -i 's,/sbin/,,g' ctdb/config/functions
@@ -73,6 +78,8 @@ stdenv.mkDerivation rec {
 
   stripAllList = [ "bin" "sbin" ];
 
+  postInstall = "wrapPythonPrograms";
+
   postFixup = ''
     export SAMBA_LIBS="$(find $out -type f -name \*.so -exec dirname {} \; | sort | uniq)"
     read -r -d "" SCRIPT << EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6616c76f9a5d..1a5869bd3d09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9005,7 +9005,7 @@ let
   samba3 = callPackage ../servers/samba/3.x.nix { };
 
   samba4 = callPackage ../servers/samba/4.x.nix {
-    python = python2;
+    pythonPackages = python2Packages;
     kerberos = heimdal;
     gnutls = gnutls33;
     # enableLDAP
