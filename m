From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] botanUnstable: remove, unused
Date: Mon, 13 Nov 2017 04:20:45 +0000
Message-ID: <31585.patch.0c9068bbfec7@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/0c9068bbfec7370b4267c79efdd7af75e000e75b
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f5038535280c06d14ba4efa05b8bef94b3d385c)
---
 pkgs/development/libraries/botan/unstable.nix      |  9 ---------
 pkgs/development/libraries/botan/unstable.upstream | 10 ----------
 pkgs/top-level/all-packages.nix                    |  1 -
 3 files changed, 20 deletions(-)
 delete mode 100644 pkgs/development/libraries/botan/unstable.nix
 delete mode 100644 pkgs/development/libraries/botan/unstable.upstream

diff --git a/pkgs/development/libraries/botan/unstable.nix b/pkgs/development/libraries/botan/unstable.nix
deleted file mode 100644
index 6ae151dcc64c..000000000000
--- a/pkgs/development/libraries/botan/unstable.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix (args // {
-  baseVersion = "1.11";
-  revision = "34";
-  sha256 = "05hzffp0dxac7414a84z0fgv980cnfx55ch2y4vpg5nvin7m9bar";
-  openssl = null;
-  postPatch = "sed '1i#include <cmath>' -i src/tests/test_bigint.cpp";
-})
diff --git a/pkgs/development/libraries/botan/unstable.upstream b/pkgs/development/libraries/botan/unstable.upstream
deleted file mode 100644
index c03bc7a6c3bd..000000000000
--- a/pkgs/development/libraries/botan/unstable.upstream
+++ /dev/null
@@ -1,10 +0,0 @@
-url http://botan.randombit.net/download.html
-version_link 'Botan-[0-9]+[.][0-9]+([.][0-9]+)?[.](tgz|tbz|tbz2|tar[.]bz2)$'
-ensure_version
-attribute_name botanUnstable
-do_overwrite(){
-  ensure_hash
-  set_var_value sha256 $CURRENT_HASH
-  set_var_value baseVersion ${CURRENT_VERSION%.*}
-  set_var_value revision ${CURRENT_VERSION##*.}
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e46c09cae701..3f9447df25f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7751,7 +7751,6 @@ with pkgs;
 
   botan = callPackage ../development/libraries/botan { };
   botan2 = callPackage ../development/libraries/botan/2.0.nix { };
-  botanUnstable = callPackage ../development/libraries/botan/unstable.nix { };
 
   box2d = callPackage ../development/libraries/box2d { };
 
