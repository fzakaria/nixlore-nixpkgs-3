From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg: only enable ldap support by default on linux
Date: Sat, 02 May 2020 22:11:08 +0000
Message-ID: <86616.patch.5e80b2bbbe1e@nixpkgs.nixlore.dev>
In-Reply-To: <86616@nixpkgs.nixlore.dev>
References: <86616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86616/commits/5e80b2bbbe1ed0083dea02d03e980a42aa0a6f76
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/20.nix | 7 +++++--
 pkgs/tools/security/gnupg/22.nix | 8 +++++---
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
index f5b693fed35a..879e9466704a 100644
--- a/pkgs/tools/security/gnupg/20.nix
+++ b/pkgs/tools/security/gnupg/20.nix
@@ -4,12 +4,14 @@
 # Each of the dependencies below are optional.
 # Gnupg can be built without them at the cost of reduced functionality.
 , pinentry ? null, guiSupport ? false
-, openldap ? null, bzip2 ? null, libusb-compat-0_1 ? null, curl ? null
+, openldapSupport ? stdenv.isLinux, openldap ? null
+, bzip2 ? null, libusb-compat-0_1 ? null, curl ? null
 }:
 
 with stdenv.lib;
 
 assert guiSupport -> pinentry != null;
+assert openldapSupport -> openldap != null;
 
 stdenv.mkDerivation rec {
   pname = "gnupg";
@@ -22,7 +24,8 @@ stdenv.mkDerivation rec {
 
   buildInputs
     = [ readline zlib libgpgerror libgcrypt libassuan libksba pth
-        openldap bzip2 libusb-compat-0_1 curl libiconv ];
+        bzip2 libusb-compat-0_1 curl libiconv ]
+    ++ optional openldapSupport openldap;
 
   patches = [ ./gpgkey2ssh-20.patch ];
 
diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 7c095cffa311..ad1c36879469 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -4,7 +4,8 @@
 # Each of the dependencies below are optional.
 # Gnupg can be built without them at the cost of reduced functionality.
 , guiSupport ? true, enableMinimal ? false
-, adns ? null , bzip2 ? null , gnutls ? null , libusb1 ? null , openldap ? null
+, openldapSupport ? stdenv.isLinux, openldap ? null
+, adns ? null , bzip2 ? null , gnutls ? null , libusb1 ? null
 , pcsclite ? null , pinentry ? null , readline ? null , sqlite ? null , zlib ?
 null
 }:
@@ -12,6 +13,7 @@ null
 with stdenv.lib;
 
 assert guiSupport -> pinentry != null && enableMinimal == false;
+assert openldapSupport -> openldap != null;
 
 stdenv.mkDerivation rec {
   pname = "gnupg";
@@ -27,8 +29,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig texinfo ];
   buildInputs = [
     libgcrypt libassuan libksba libiconv npth gettext
-    readline libusb1 gnutls adns openldap zlib bzip2 sqlite
-  ];
+    readline libusb1 gnutls adns zlib bzip2 sqlite
+  ] ++ optional openldapSupport openldap;
 
   patches = [
     ./fix-libusb-include-path.patch
