From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] Remove wtk
Date: Mon, 07 Apr 2014 14:14:15 +0000
Message-ID: <2160.patch.ccbc46ff63c1@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/ccbc46ff63c1d279772f527628e34145d59f8d19
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/development/libraries/wtk/builder.sh  | 27 ----------------------
 pkgs/development/libraries/wtk/default.nix | 25 --------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 54 deletions(-)
 delete mode 100644 pkgs/development/libraries/wtk/builder.sh
 delete mode 100644 pkgs/development/libraries/wtk/default.nix

diff --git a/pkgs/development/libraries/wtk/builder.sh b/pkgs/development/libraries/wtk/builder.sh
deleted file mode 100644
index 6db9469e46d2..000000000000
--- a/pkgs/development/libraries/wtk/builder.sh
+++ /dev/null
@@ -1,27 +0,0 @@
-source $stdenv/setup
-
-mkdir unzipped
-pushd unzipped
-unzip $src || true
-popd
-
-mkdir -p $out
-mv unzipped/* $out/
-
-# Remove crap in the root directory.
-for file in $out/*
-do
-  if test -f $file ; then
-    rm $file
-  fi
-done
-
-# Set the dynamic linker.
-rpath=
-for i in $libraries; do
-    rpath=$rpath${rpath:+:}$i/lib
-done
-find $out -type f -perm +100 \
-    -exec patchelf --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" {} \;
-find $out -type f -perm +100 \
-    -exec patchelf --set-rpath "$rpath" {} \;
diff --git a/pkgs/development/libraries/wtk/default.nix b/pkgs/development/libraries/wtk/default.nix
deleted file mode 100644
index c9e7fb4249d9..000000000000
--- a/pkgs/development/libraries/wtk/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, requireFile, unzip, xlibs }:
-
-assert stdenv.system == "i686-linux";
-
-stdenv.mkDerivation rec {
-  name = "sun-java-wtk-2.5.2_01";
-
-  src = requireFile {
-    url = meta.homepage;
-    name = "sun_java_wireless_toolkit-2.5.2_01-linuxi486.bin.sh";
-    sha256 = "1cjb9c27847wv0hq3j645ckn4di4vsfvp29fr4zmdqsnvk4ahvj1";
-  };
-
-  builder = ./builder.sh;
-
-  buildInputs = [ unzip ];
-
-  libraries = [ xlibs.libXpm xlibs.libXt xlibs.libX11 xlibs.libICE xlibs.libSM stdenv.gcc.gcc ];
-
-  meta = {
-    homepage = http://java.sun.com/products/sjwtoolkit/download.html;
-    description = "Sun Java Wireless Toolkit 2.5.2_01 for CLDC";
-    license = "unfree";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8df7ac6832f8..efedadf53882 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6017,8 +6017,6 @@ let
       else stdenv;
   };
 
-  wtk = callPackage ../development/libraries/wtk { };
-
   x264 = callPackage ../development/libraries/x264 { };
 
   xapian = callPackage ../development/libraries/xapian { };
