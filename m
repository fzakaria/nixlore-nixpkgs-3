From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] liberation fonts: drop binary packages
Date: Sat, 01 Dec 2018 19:25:35 +0000
Message-ID: <51331.patch.92a4bcf89bb0@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/92a4bcf89bb066d9a6c622c8ef82b8876d8e826b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means the following packages  are removed:
  - liberation_ttf_v1_binary
  - liberation_ttf_v2_binary

I've renamed these attributes because the binary form is removed:

  - liberation_ttf_v1_from_source -> liberation_ttf_v1
  - liberation_ttf_v2_from_source -> liberation_ttf_v2

Aliases are added for these.
---
 .../fonts/redhat-liberation-fonts/default.nix  | 18 ++----------------
 pkgs/top-level/aliases.nix                     |  3 ++-
 pkgs/top-level/all-packages.nix                | 13 ++++++-------
 3 files changed, 10 insertions(+), 24 deletions(-)

diff --git a/pkgs/data/fonts/redhat-liberation-fonts/default.nix b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
index 28e9d7570b37..58ea9e41613b 100644
--- a/pkgs/data/fonts/redhat-liberation-fonts/default.nix
+++ b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
@@ -49,21 +49,14 @@ let
     };
 
 in {
-  liberation_ttf_v1_from_source = common rec {
+  liberation_ttf_v1 = common rec {
     version = "1.07.5";
     url = https://github.com/liberationfonts/liberation-1.7-fonts/files/2175696/liberation-fonts-1.07.5.tar.gz;
     sha256 = "0k1p2nrbx5vjs93x6z91z8y6nkn1vv1zncd02kp9v0ghf0ddmsaa";
     nativeBuildInputs = [ fontforge ];
     outputHash = "16jn17p22z2vip58aza2dfg1ri31ki6z3hsnmidfqfi7v8k83vq4";
   };
-  liberation_ttf_v1_binary = common rec {
-    version = "1.07.5";
-    url = https://github.com/liberationfonts/liberation-1.7-fonts/files/2175699/liberation-fonts-ttf-1.07.5.tar.gz;
-    sha256 = "0wx999dx83azjqrz56pldnan41k8g12zrccg15j5nqhg7k6687r0";
-    nativeBuildInputs = [ ];
-    outputHash = "1spdwjlswylhl89yz35fnrin55n68hyx82laglicnhwwxv2vapg2";
-  };
-  liberation_ttf_v2_from_source = common rec {
+  liberation_ttf_v2 = common rec {
     version = "2.00.4";
     url = https://github.com/liberationfonts/liberation-fonts/files/2579282/liberation-fonts-2.00.4.tar.gz;
     sha256 = "13f5c5q0kim3l1v2l4v2wqyfhl4fb4c27yq77zpyl7hnm5kfqicl";
@@ -75,11 +68,4 @@ in {
     '';
     outputHash = "14c0c5n4vzd5y0hf9jkh48h12kkd8hlg94npbmv41j449g6wv6vn";
   };
-  liberation_ttf_v2_binary = common rec {
-    version = "2.00.4";
-    url = https://github.com/liberationfonts/liberation-fonts/files/2579281/liberation-fonts-ttf-2.00.4.tar.gz;
-    sha256 = "0ifz9b6dd3rdx47f0lsjvk3jnkhiq6py4njnpva77jqfbvy9a3n4";
-    nativeBuildInputs = [ ];
-    outputHash = "0946hqjrb4qlvfgr909zv44bzrs2wyz7v24nz2f5flh25s9bmyzd";
-  };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 02971c5dcff6..2e130a59bbdd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -159,7 +159,8 @@ mapAliases ({
   libcap_pam = if stdenv.isLinux then libcap.pam else null; # added 2016-04-29
   libcap_progs = libcap.out; # added 2016-04-29
   libdbusmenu_qt5 = libsForQt5.libdbusmenu;  # added 2015-12-19
-  libdbusmenu-glib = libdbusmenu; # added 2018-05-01
+  liberation_ttf_v1_from_source = liberation_ttf_v1; # added 2018-12-12
+  liberation_ttf_v2_from_source = liberation_ttf_v2; # added 2018-12-12
   libgnome_keyring = libgnome-keyring; # added 2018-02-25
   libgnome_keyring3 = libgnome-keyring3; # added 2018-02-25
   libgumbo = gumbo; # added 2018-01-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc18e0a06111..563e5e78d479 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15382,11 +15382,10 @@ with pkgs;
   league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
 
   inherit (callPackages ../data/fonts/redhat-liberation-fonts { })
-    liberation_ttf_v1_from_source
-    liberation_ttf_v1_binary
-    liberation_ttf_v2_from_source
-    liberation_ttf_v2_binary;
-  liberation_ttf = liberation_ttf_v2_binary;
+    liberation_ttf_v1
+    liberation_ttf_v2
+    ;
+  liberation_ttf = liberation_ttf_v2;
 
   liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
   liberationsansnarrow_binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix { };
@@ -17738,8 +17737,8 @@ with pkgs;
       fontDirectories = [
         carlito dejavu_fonts
         freefont_ttf xorg.fontmiscmisc
-        liberation_ttf_v1_binary
-        liberation_ttf_v2_binary
+        liberation_ttf_v1
+        liberation_ttf_v2
       ];
     };
     clucene_core = clucene_core_2;
