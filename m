From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] s/p11_kit/p11-kit/
Date: Tue, 14 Feb 2017 12:27:26 +0000
Message-ID: <22789.patch.3b2aae2f6b6f@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789/commits/3b2aae2f6b6f82200d806258c3c8d51d588ed8db
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/freeipa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index 81c015e2f518..8bdbaa5cc4e1 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, writeText, pkgconfig, autoconf, automake, kerberos,
-  openldap, popt, sasl, curl, xmlrpc_c, ding-libs, p11_kit, gettext, nspr, nss,
+  openldap, popt, sasl, curl, xmlrpc_c, ding-libs, p11-kit, gettext, nspr, nss,
   dirsrv, svrcore, libuuid, talloc, tevent, samba, libunistring, libverto,
   systemd, python2, bind, pyhbac, jre, rhino, lesscpy }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    kerberos openldap popt sasl curl xmlrpc_c pkgconfig ding-libs p11_kit
+    kerberos openldap popt sasl curl xmlrpc_c pkgconfig ding-libs p11-kit
     python2 autoconf nspr nss dirsrv svrcore libuuid talloc tevent samba
     libunistring libverto systemd bind
   ] ++ pythonInputs;
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
       --replace klist ${kerberos}/bin/klist
 
     substituteInPlace ipapython/p11helper.py \
-      --replace "ctypes.util.find_library('p11-kit')" \"${p11_kit}/lib/libp11-kit.so\"
+      --replace "ctypes.util.find_library('p11-kit')" \"${p11-kit}/lib/libp11-kit.so\"
 
     for file in daemons/ipa-slapi-plugins/*/Makefile.*; do
       substituteInPlace $file \
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
       --subst-var-by kerberos ${kerberos}
   '';
 
-  PYTHON="${python2}/bin/python";
+  PYTHON="${python2.intepreter}";
 
   configurePhase = ''
     for dir in asn1 client daemons install; do
