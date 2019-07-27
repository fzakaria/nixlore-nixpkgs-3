From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sat, 27 Jul 2019 19:53:16 +0000
Message-ID: <65469.c515709307@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515709307
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went further with this patch:
```diff
diff --git a/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
index 70a6bc0f130..e7c46b4705f 100644
--- a/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchzip,
-  autoconf, automake, libtool,
-  cups, popt, libtiff, libpng,
+{ stdenv, lib, fetchzip, breakpointHook,
+  autoconf, automake, libtool, gtk2,
+  cups, popt, libtiff, libpng, pkg-config,
   ghostscript, glib, libusb, libxml2 }:
 
 /* this derivation is basically just a transcription of the rpm .spec
@@ -30,8 +30,8 @@ in stdenv.mkDerivation rec {
     sha256 = "03v4yn346xn4hk498lzz8ykdbhd4l8qna909fmr0qrkypyhd4627";
   };
 
-  buildInputs = [ autoconf libtool automake
-                  cups popt libtiff libpng
+  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
+  buildInputs = [ cups popt libtiff libpng gtk2
                   ghostscript glib libusb libxml2 ];
 
   # patches from https://github.com/tokiclover/bar-overlay/tree/master/net-print/cnijfilter
@@ -69,12 +69,22 @@ in stdenv.mkDerivation rec {
     cd ../backendnet
     ./autogen.sh --prefix=$out --enable-libpath=$out/lib/bjlib --enable-progpath=$out/bin
 
+    cd ../lgmon
+    # no --prefix=$out because it builds a static library that the build system looks for in lgmon/src
+    ./autogen.sh
+
     cd ../cngpijmon/cnijnpr
     ./autogen.sh --prefix=$out --enable-libpath=$out/lib/bjlib
 
     cd ../..;
   '';
 
+  preBuild = ''
+    pushd lgmon
+    make
+    popd
+  '';
+
   preInstall = ''
     mkdir -p $out/bin $out/lib/cups/filter $out/share/cups/model;
   '';
       
```
