From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Simplify changes
Date: Sat, 27 Oct 2018 06:21:16 +0000
Message-ID: <49218.patch.a2f0c95baf57@nixpkgs.nixlore.dev>
In-Reply-To: <49218@nixpkgs.nixlore.dev>
References: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218/commits/a2f0c95baf57fb735dd47b5db73274f7e75df7c9
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix          |  4 +-
 .../system/activation/activation-script.nix   |  4 +-
 pkgs/os-specific/linux/musl-utils/default.nix | 42 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 2 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/musl-utils/default.nix

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index aea6f1ad88ef..c07e19bd03c4 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,9 +19,7 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      (if pkgs.stdenv.hostPlatform.isMusl
-       then pkgs.musl-utils
-       else pkgs.glibc) # for ldd, getent
+      pkgs.glibc # for ldd, getent
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 9eaa70ff9fc2..b1eaf0189562 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -21,9 +21,7 @@ let
     [ coreutils
       gnugrep
       findutils
-      (if pkgs.stdenv.hostPlatform.isMusl
-       then pkgs.musl-utils
-       else glibc) # needed for getent
+      glibc # needed for getent
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
diff --git a/pkgs/os-specific/linux/musl-utils/default.nix b/pkgs/os-specific/linux/musl-utils/default.nix
deleted file mode 100644
index f2ce9b2e3df0..000000000000
--- a/pkgs/os-specific/linux/musl-utils/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, lib, musl, ... }:
-
-with lib;
-
-let
-  getent_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getent.c;
-    sha256 = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
-  };
-
-  getconf_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getconf.c;
-    sha256 = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
-  };
-
-  iconv_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/iconv.c;
-    sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
-  };
-
-in stdenv.mkDerivation rec {
-  name = "musl-utils-${version}";
-  version = "1.1.20";
-
-  buildInputs = [ musl ];
-
-  unpackPhase = "true";
-
-  buildPhase = ''
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getent_c} -o getent
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getconf_c} -o getconf
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${iconv_c} -o iconv
-  '';
-
-  installPhase = ''
-     mkdir -p $out/bin
-     cp getent $out/bin/getent
-     cp getconf $out/bin/getconf
-     cp iconv $out/bin/iconv
-     ln -s ${musl}/lib/libc.so $out/bin/ldd
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1abec3b19ea..1fdeed352907 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14662,7 +14662,6 @@ with pkgs;
   multipath-tools = callPackage ../os-specific/linux/multipath-tools { };
 
   musl = callPackage ../os-specific/linux/musl { };
-  musl-utils = callPackage ../os-specific/linux/musl-utils { };
 
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
