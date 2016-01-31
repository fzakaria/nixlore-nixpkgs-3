From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertop: fix hard coded path to xset
Date: Sun, 31 Jan 2016 00:06:19 +0000
Message-ID: <12707.patch.e09a0a5f8ffa@nixpkgs.nixlore.dev>
In-Reply-To: <12707@nixpkgs.nixlore.dev>
References: <12707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12707/commits/e09a0a5f8ffacdcf9798116d1322075c563f738d
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added xorg.xset dependency for the powertop -c
command
- Added substituteInPlace to correct
the path to xset in src/calibrate/calibrate.cpp

- Referenced in :
https://github.com/NixOS/nixpkgs/issues/12662
---
 pkgs/os-specific/linux/powertop/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/powertop/default.nix b/pkgs/os-specific/linux/powertop/default.nix
index ef1dbf00b52c..afdc8d98abda 100644
--- a/pkgs/os-specific/linux/powertop/default.nix
+++ b/pkgs/os-specific/linux/powertop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, gettext, libnl, ncurses, pciutils, pkgconfig, zlib }:
+{ stdenv, fetchurl, gettext, libnl, ncurses, pciutils, pkgconfig, zlib, xorg }:
 
 stdenv.mkDerivation rec {
   name = "powertop-2.8";
@@ -8,10 +8,11 @@ stdenv.mkDerivation rec {
     sha256 = "0nlwazxbnn0k6q5f5b09wdhw0f194lpzkp3l7vxansqhfczmcyx8";
   };
 
-  buildInputs = [ gettext libnl ncurses pciutils pkgconfig zlib ];
+  buildInputs = [ gettext libnl ncurses pciutils pkgconfig zlib xorg.xset ];
 
   postPatch = ''
     substituteInPlace src/main.cpp --replace "/sbin/modprobe" "modprobe"
+    substituteInPlace src/calibrate/calibrate.cpp --replace "/usr/bin/xset" "xset"
   '';
 
   meta = {
