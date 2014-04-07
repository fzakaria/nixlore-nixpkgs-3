From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] Remove megacli
Date: Mon, 07 Apr 2014 14:14:06 +0000
Message-ID: <2160.patch.c95ceede137e@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/c95ceede137e2dc5bcb2755bdc0b8703f66a15de
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/tools/misc/megacli/default.nix | 35 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/tools/misc/megacli/default.nix

diff --git a/pkgs/tools/misc/megacli/default.nix b/pkgs/tools/misc/megacli/default.nix
deleted file mode 100644
index 2b15d4470c36..000000000000
--- a/pkgs/tools/misc/megacli/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, rpm, cpio, ncurses, patchelf, makeWrapper, requireFile, unzip }:
-
-assert stdenv.system == "x86_64-linux";
-
-stdenv.mkDerivation rec {
-  name = "megacli-8.07.07";
-
-  src =
-    requireFile {
-      name = "8.07.07_MegaCLI.zip";
-      url = http://www.lsi.com/downloads/Public/MegaRAID%20Common%20Files/8.07.07_MegaCLI.zip;
-      sha256 = "11jzvh25mlygflazd37gi05xv67im4rgq7sbs5nwgw3gxdh4xfjj";
-    };
-
-  buildInputs = [rpm cpio ncurses unzip makeWrapper];
-  libPath =
-    stdenv.lib.makeLibraryPath
-       [ stdenv.gcc.gcc stdenv.gcc.libc ncurses ];
-
-  buildCommand = ''
-    ensureDir $out/bin
-    cd $out
-    unzip ${src}
-    rpm2cpio linux/MegaCli-8.07.07-1.noarch.rpm | cpio -idmv
-    ${patchelf}/bin/patchelf --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" --set-rpath ${libPath}:$out/opt/lsi/3rdpartylibs/x86_64:$out/opt/lsi/3rdpartylibs:${stdenv.gcc.gcc}/lib64:${stdenv.gcc.gcc}/lib opt/MegaRAID/MegaCli/MegaCli64
-    wrapProgram $out/opt/MegaRAID/MegaCli/MegaCli64 --set LD_LIBRARY_PATH $out/opt/lsi/3rdpartylibs/x86_64
-    ln -s $out/opt/MegaRAID/MegaCli/MegaCli64 $out/bin/MegaCli64
-    eval fixupPhase
-  '';
-
-  meta = {
-    description = "CLI program for LSI MegaRAID cards, which also works with some Dell PERC RAID cards";
-    license = "unfree";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce9bf517e623..c6d447c64ceb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1392,8 +1392,6 @@ let
 
   mdbtools_git = callPackage ../tools/misc/mdbtools/git.nix { };
 
-  megacli = callPackage ../tools/misc/megacli { };
-
   megatools = callPackage ../tools/networking/megatools { };
 
   minecraft = callPackage ../games/minecraft { };
