From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libnfc: 1.7.1 -> 2019-08-21
Date: Sun, 20 Oct 2019 01:00:31 +0000
Message-ID: <71412.patch.9ee642755029@nixpkgs.nixlore.dev>
In-Reply-To: <71412@nixpkgs.nixlore.dev>
References: <71412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71412/commits/9ee64275502968d51ab593dd9905179a91865c0f
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also builds from source now
---
 pkgs/development/libraries/libnfc/default.nix | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
index 3d069d7a168d..639d800069c2 100644
--- a/pkgs/development/libraries/libnfc/default.nix
+++ b/pkgs/development/libraries/libnfc/default.nix
@@ -1,15 +1,25 @@
-{ stdenv, fetchurl, libusb, readline }:
+{ stdenv, fetchFromGitHub
+, cmake, pkgconfig
+, libusb, pcsclite, acsccid }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "libnfc";
-  version = "1.7.1";
+  version = "2019-08-21";
 
-  src = fetchurl {
-    url = "http://dl.bintray.com/nfc-tools/sources/libnfc-1.7.1.tar.bz2";
-    sha256 = "0wj0iwwcpmpalyk61aa7yc6i4p9hgdajkrgnlswgk0vnwbc78pll";
+  src = fetchFromGitHub {
+    owner = "nfc-tools";
+    repo = "libnfc";
+    rev = "f8b28523d710c2354e1dc9094be5ebbaff494ea3";
+    sha256 = "0kpm436cw5f1344fbgni0ak89kk29z2n25d847wd84qxwqpak27q";
   };
 
-  buildInputs = [ libusb readline ];
+  buildInputs = [ libusb pcsclite acsccid ];
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  cmakeFlags = [
+    "-DLIBNFC_DRIVER_ACR122_PCSC=ON"
+  ];
 
   meta = with stdenv.lib; {
     description = "Open source library libnfc for Near Field Communication";
