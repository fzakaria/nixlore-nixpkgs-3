From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] plymouth: cleanup derivation
Date: Fri, 03 Apr 2020 01:54:43 +0000
Message-ID: <84158.patch.0e34fb021917@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158/commits/0e34fb021917972474759964d7652d83eba4d0f3
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/plymouth/default.nix | 35 ++++++++++++---------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
index 7a6c227f401f..3265ba75b95f 100644
--- a/pkgs/os-specific/linux/plymouth/default.nix
+++ b/pkgs/os-specific/linux/plymouth/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, autoreconfHook, pkgconfig, libxslt, docbook_xsl
-, gtk3, udev, systemd, lib
+{ lib, stdenv, fetchurl, autoreconfHook, pkgconfig, libxslt, docbook_xsl
+, gtk3, udev, systemd
 }:
 
 stdenv.mkDerivation rec {
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    autoreconfHook pkgconfig libxslt docbook_xsl
+    pkgconfig autoreconfHook
+    libxslt docbook_xsl
   ];
 
   buildInputs = [
@@ -28,35 +29,39 @@ stdenv.mkDerivation rec {
       configure.ac
   '';
 
+  configurePlatforms = [ "host" ];
+
   configureFlags = [
     "--sysconfdir=/etc"
-    "--with-systemdunitdir=${placeholder "out"}/etc/systemd/system"
     "--localstatedir=/var"
+    "--with-systemdunitdir=${placeholder "out"}/etc/systemd/system"
+
     "--with-logo=/etc/plymouth/logo.png"
+    "--with-release-file=/etc/os-release"
+
     "--with-background-color=0x000000"
     "--with-background-start-color-stop=0x000000"
     "--with-background-end-color-stop=0x000000"
-    "--with-release-file=/etc/os-release"
-    "--without-system-root-install"
+
     "--without-rhgb-compat-link"
-    "--enable-tracing"
-    "--enable-systemd-integration"
+    "--without-system-root-install"
+
+    "--enable-gtk"
     "--enable-pango"
+    "--enable-tracing"
     "--enable-gdm-transition"
-    "--enable-gtk"
+    "--enable-systemd-integration"
     "ac_cv_path_SYSTEMD_ASK_PASSWORD_AGENT=${lib.getBin systemd}/bin/systemd-tty-ask-password-agent"
   ];
 
-  configurePlatforms = [ "host" ];
-
   installFlags = [
-    "plymouthd_defaultsdir=$(out)/share/plymouth"
     "plymouthd_confdir=$(out)/etc/plymouth"
+    "plymouthd_defaultsdir=$(out)/share/plymouth"
   ];
 
-  meta = with stdenv.lib; {
-    homepage = "http://www.freedesktop.org/wiki/Software/Plymouth";
-    description = "A graphical boot animation";
+  meta = with lib; {
+    homepage = "https://www.freedesktop.org/wiki/Software/Plymouth/";
+    description = "Boot splash and boot logger";
     license = licenses.gpl2;
     maintainers = [ maintainers.goibhniu ];
     platforms = platforms.linux;
