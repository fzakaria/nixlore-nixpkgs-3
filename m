From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hplip: introduce nettools dependency
Date: Wed, 07 Jun 2017 05:59:22 +0000
Message-ID: <26439.patch.db23223839d4@nixpkgs.nixlore.dev>
In-Reply-To: <26439@nixpkgs.nixlore.dev>
References: <26439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26439/commits/db23223839d44e88d946396bf386cda16a937082
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some HP printers (notably a HP MFP M477fnw) need to run `hostname` as part of
the printing process. This executable is provided by the "nettools" package.
---
 pkgs/misc/drivers/hplip/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index 62f94ae6fc9f..04624515e74a 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, substituteAll
 , pkgconfig
 , cups, zlib, libjpeg, libusb1, pythonPackages, sane-backends, dbus, usbutils
-, net_snmp, openssl, polkit
+, net_snmp, openssl, polkit, nettools
 , bash, coreutils, utillinux
 , qtSupport ? true
 , withPlugin ? false
@@ -58,6 +58,7 @@ pythonPackages.buildPythonApplication {
     sane-backends
     dbus
     net_snmp
+    nettools
     openssl
   ];
 
@@ -73,7 +74,8 @@ pythonPackages.buildPythonApplication {
     usbutils
   ] ++ stdenv.lib.optionals qtSupport [
     pyqt4
-  ];
+  ]
+  ++ [ nettools ];
 
   prePatch = ''
     # HPLIP hardcodes absolute paths everywhere. Nuke from orbit.
