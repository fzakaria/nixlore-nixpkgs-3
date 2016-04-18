From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip : add openssl as buildInput
Date: Mon, 18 Apr 2016 11:43:55 +0000
Message-ID: <14801.patch.505951132436@nixpkgs.nixlore.dev>
In-Reply-To: <14801@nixpkgs.nixlore.dev>
References: <14801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14801/commits/50595113243607d18a1b050e232ffee32b7a70d6
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/hplip/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index cd8e906c8171..7aed8dad5995 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, substituteAll
 , pkgconfig
 , cups, zlib, libjpeg, libusb1, pythonPackages, sane-backends, dbus, usbutils
-, net_snmp, polkit
+, net_snmp, openssl, polkit
 , bash, coreutils, utillinux
 , qtSupport ? true, qt4, pyqt4
 , withPlugin ? false
@@ -59,6 +59,7 @@ stdenv.mkDerivation {
     sane-backends
     dbus
     net_snmp
+    openssl
   ] ++ stdenv.lib.optionals qtSupport [
     qt4
   ];
