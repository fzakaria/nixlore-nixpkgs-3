From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kismet: 2016-07-R1 -> 2019-09-R1
Date: Tue, 05 Nov 2019 17:23:41 +0000
Message-ID: <72846.patch.602907127e84@nixpkgs.nixlore.dev>
In-Reply-To: <72846@nixpkgs.nixlore.dev>
References: <72846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72846/commits/602907127e842ff4edcfc7a19a8dfcb4363a2e12
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sniffers/kismet/default.nix    | 40 +++++++++++++++++--
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
index 0005a5d230d7..84de14b2ee69 100644
--- a/pkgs/applications/networking/sniffers/kismet/default.nix
+++ b/pkgs/applications/networking/sniffers/kismet/default.nix
@@ -1,16 +1,48 @@
-{ stdenv, fetchurl, pkgconfig, libpcap, ncurses, expat, pcre, libnl }:
+{ stdenv, fetchurl
+, pkgconfig
+, libpcap
+, ncurses
+, expat
+, pcre
+, python3
+, libnl
+, zlib
+, libmicrohttpd
+, sqlite
+, protobuf
+, protobufc
+, libusb1
+}:
 
+let
+  py3 = python3.withPackages(ps: with ps; [ setuptools ]);
+in
 stdenv.mkDerivation rec {
   pname = "kismet";
-  version = "2016-07-R1";
+  version = "2019-09-R1";
 
   src = fetchurl {
     url = "https://www.kismetwireless.net/code/${pname}-${version}.tar.xz";
-    sha256 = "0dz28y4ay4lskhl0lawqy2dkcrhgfkbg06v22qxzzw8i6caizcmx";
+    sha256 = "0vffcvyx777kd65acm9hzcxbf689k33ifkszkwgrbaab0kj3mwy3";
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libpcap ncurses expat pcre libnl ];
+
+  buildInputs = [
+    expat
+    libmicrohttpd
+    libnl
+    libpcap
+    libusb1
+    ncurses
+    pcre
+    protobuf
+    protobufc
+    py3
+    sqlite
+    zlib
+  ];
+
   postConfigure = ''
     sed -e 's/-o $(INSTUSR)//' \
         -e 's/-g $(INSTGRP)//' \
