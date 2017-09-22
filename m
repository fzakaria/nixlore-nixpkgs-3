From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] bluez: 5.43 -> 5.47 for CVE-2017-1000250
Date: Fri, 22 Sep 2017 15:06:09 +0000
Message-ID: <29669.patch.c8b1784ed422@nixpkgs.nixlore.dev>
In-Reply-To: <29669@nixpkgs.nixlore.dev>
References: <29669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29669/commits/c8b1784ed422b20f8d525bc084ff947f8fde870f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #29289.

(cherry picked from commit dadb16a57f6b13393d5f34d0e009ec0c2e50079b)
---
 pkgs/os-specific/linux/bluez/bluez5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/bluez/bluez5.nix b/pkgs/os-specific/linux/bluez/bluez5.nix
index 89734b321fc0..f0a59f36e433 100644
--- a/pkgs/os-specific/linux/bluez/bluez5.nix
+++ b/pkgs/os-specific/linux/bluez/bluez5.nix
@@ -5,11 +5,11 @@
 assert stdenv.isLinux;
 
 stdenv.mkDerivation rec {
-  name = "bluez-5.43";
+  name = "bluez-5.47";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/${name}.tar.xz";
-    sha256 = "05cdnpz0w2lwq2x5ba87q1h2wgb4lfnpbnbh6p7499hx59fw1j8n";
+    sha256 = "1j22hfjz0fp4pgclgz9mfcwjbr4wqgah3gd2qhfg4r6msmybyxfg";
   };
 
   pythonPath = with pythonPackages;
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--enable-library"
     "--enable-cups"
+    "--enable-pie"
     "--with-dbusconfdir=$(out)/etc"
     "--with-dbussystembusdir=$(out)/share/dbus-1/system-services"
     "--with-dbussessionbusdir=$(out)/share/dbus-1/services"
@@ -53,7 +54,6 @@ stdenv.mkDerivation rec {
   # FIXME: Move these into a separate package to prevent Bluez from
   # depending on Python etc.
   postInstall = ''
-    cp ./attrib/gatttool $out/bin/gatttool
     mkdir -p $test/test
     cp -a test $test
     pushd $test/test
