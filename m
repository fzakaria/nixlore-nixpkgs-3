From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] use python3.pkgs instead of python3Packages
Date: Sat, 25 Nov 2017 21:29:22 +0000
Message-ID: <32042.patch.bf5ca637d654@nixpkgs.nixlore.dev>
In-Reply-To: <32042@nixpkgs.nixlore.dev>
References: <32042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32042/commits/bf5ca637d654f7187d416e294da29b3158cd22e2
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incoporated review comment reported by FRidh
---
 pkgs/development/libraries/lirc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
index 0be49915f214..bdde4a93d3c0 100644
--- a/pkgs/development/libraries/lirc/default.nix
+++ b/pkgs/development/libraries/lirc/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, alsaLib, bash, help2man, pkgconfig, xlibsWrapper
-, python3Packages, libxslt, systemd, libusb, libftdi1 }:
+{ stdenv, fetchurl, alsaLib, bash, help2man, pkgconfig, xlibsWrapper, python3
+, libxslt, systemd, libusb, libftdi1 }:
 
 stdenv.mkDerivation rec {
   name = "lirc-0.9.4d";
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig help2man ];
 
   buildInputs = [ alsaLib xlibsWrapper libxslt systemd libusb libftdi1 ]
-  ++ (with python3Packages; [ python pyyaml ]);
+  ++ (with python3.pkgs; [ python pyyaml ]);
 
   configureFlags = [
     "--sysconfdir=/etc"
