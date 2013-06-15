From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kerberos in openssh
Date: Sat, 15 Jun 2013 07:10:49 +0000
Message-ID: <627.patch.2026696fdbb2@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627/commits/2026696fdbb20cbbb5a57f6ad320a25e31e66624
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/default.nix | 15 ++++++++++++---
 pkgs/top-level/all-packages.nix           | 18 +++++++++++++-----
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 9de3156f2a75..551b4b90465c 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -1,8 +1,12 @@
 { stdenv, fetchurl, zlib, openssl, perl, libedit, pkgconfig, pam
 , etcDir ? null
 , hpnSupport ? false
+, withKerberos ? false
+, kerberos
 }:
 
+assert withKerberos -> kerberos != null;
+
 let
 
   hpnSrc = fetchurl {
@@ -13,10 +17,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "openssh-6.2p1";
+  basename = "openssh-6.2p1";
+  # make the option visible
+  name = basename + (if withKerberos then "-krb5" else "");
 
   src = fetchurl {
-    url = "ftp://ftp.nl.uu.net/pub/OpenBSD/OpenSSH/portable/${name}.tar.gz";
+    url = "ftp://ftp.nl.uu.net/pub/OpenBSD/OpenSSH/portable/${basename}.tar.gz";
     sha1 = "8824708c617cc781b2bb29fa20bd905fd3d2a43d";
   };
 
@@ -32,7 +38,9 @@ stdenv.mkDerivation rec {
       ./fix-identity-warnings.patch
     ];
 
-  buildInputs = [ zlib openssl libedit pkgconfig pam ];
+  buildInputs = [ zlib openssl libedit pkgconfig pam ] ++
+    (if withKerberos then [ kerberos ] else [])
+  ;
 
   # I set --disable-strip because later we strip anyway. And it fails to strip
   # properly when cross building.
@@ -43,6 +51,7 @@ stdenv.mkDerivation rec {
       --disable-strip
       ${if pam != null then "--with-pam" else "--without-pam"}
       ${if etcDir != null then "--sysconfdir=${etcDir}" else ""}
+      ${if withKerberos  then "--with-kerberos5=${kerberos}" else ""}
     '';
 
   preConfigure =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 239c9a5a41b8..4a307df7109a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1366,11 +1366,19 @@ let
 
   opensc_dnie_wrapper = callPackage ../tools/security/opensc-dnie-wrapper { };
 
-  openssh = callPackage ../tools/networking/openssh {
-    hpnSupport = false;
-    etcDir = "/etc/ssh";
-    pam = if stdenv.isLinux then pam else null;
-  };
+  # an argument is necessary for 
+  # nix-env --arg withKerberos true -iA openssh
+  # to work
+  mkOpenssh = {withKerberos ? false }:
+    callPackage ../tools/networking/openssh {
+      hpnSupport = false;
+      etcDir = "/etc/ssh";
+      pam = if stdenv.isLinux then pam else null;
+      inherit withKerberos;
+    };
+
+  openssh = mkOpenssh { };
+  opensshKrb5 = mkOpenssh { withKerberos = true; };
 
   opensp = callPackage ../tools/text/sgml/opensp { };
 
