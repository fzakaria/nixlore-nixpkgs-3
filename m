From: "Ben Booth" <benwbooth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] autofs: add ldap support
Date: Thu, 14 Apr 2016 17:44:33 +0000
Message-ID: <14697.patch.3453451f3984@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697/commits/3453451f39849e9cfb0f210848b5119bc9f93d0a
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/autofs/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/autofs/default.nix b/pkgs/os-specific/linux/autofs/default.nix
index 3a8aa08d8a31..f764a5dd5b3e 100644
--- a/pkgs/os-specific/linux/autofs/default.nix
+++ b/pkgs/os-specific/linux/autofs/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, flex, bison, linuxHeaders }:
+{ stdenv, fetchurl, flex, bison, linuxHeaders, libxml2, kerberos, kmod,
+  openldap, sssd, cyrus_sasl, openssl }:
 
 let
   version = "5.1.1";
@@ -12,7 +13,9 @@ in stdenv.mkDerivation {
   };
 
   preConfigure = ''
-    configureFlags="--disable-move-mount --with-path=$PATH"
+    configureFlags="--disable-move-mount --with-path=$PATH --with-openldap=${openldap} --with-sasl=${cyrus_sasl}"
+    export sssldir="${sssd}/lib/sssd/modules"
+    export HAVE_SSS_AUTOFS=1
     export MOUNT=/var/run/current-system/sw/bin/mount
     export UMOUNT=/var/run/current-system/sw/bin/umount
     export MODPROBE=/var/run/current-system/sw/bin/modprobe
@@ -29,7 +32,8 @@ in stdenv.mkDerivation {
     #make install SUBDIRS="samples" # impure!
   '';
 
-  buildInputs = [ flex bison linuxHeaders ];
+  buildInputs = [ flex bison linuxHeaders libxml2 kerberos kmod openldap sssd
+                  openssl cyrus_sasl ];
 
   meta = {
     inherit version;
