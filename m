From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nss_3_51: 3.49.2 -> 3.51
Date: Tue, 10 Mar 2020 20:48:36 +0000
Message-ID: <82280.patch.109995b7282a@nixpkgs.nixlore.dev>
In-Reply-To: <82280@nixpkgs.nixlore.dev>
References: <82280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82280/commits/109995b7282a394075726d981fa54762d70368ff
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 ++--
 pkgs/development/libraries/nss/3_51.nix                  | 4 ++--
 pkgs/top-level/all-packages.nix                          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 5adeb8cf9c5e..e34d0ed3add5 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -14,7 +14,7 @@
 , rust-cbindgen, nodejs, nasm, fetchpatch
 
 # backports of newer libraries for stable firefox >= 70
-, nss_3_49_2
+, nss_3_51
 , sqlite_3_30_1
 , nspr_4_25
 , rustc_1_41
@@ -127,7 +127,7 @@ let
   })
   ++ patches;
 
-  nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_49_2 else nss;
+  nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_51 else nss;
   nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_25 else nspr;
   sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30_1 else sqlite;
   rustc_pkg = if lib.versionAtLeast ffversion "73" then rustc_1_41 else rustc;
diff --git a/pkgs/development/libraries/nss/3_51.nix b/pkgs/development/libraries/nss/3_51.nix
index 85797bc9cce7..c9f72f1c162f 100644
--- a/pkgs/development/libraries/nss/3_51.nix
+++ b/pkgs/development/libraries/nss/3_51.nix
@@ -5,7 +5,7 @@ let
     url = http://dev.gentoo.org/~polynomial-c/mozilla/nss-3.15.4-pem-support-20140109.patch.xz;
     sha256 = "10ibz6y0hknac15zr6dw4gv9nb5r5z9ym6gq18j3xqx7v7n3vpdw";
   };
-  version = "3.49.2";
+  version = "3.51";
   underscoreVersion = builtins.replaceStrings ["."] ["_"] version;
 
 in stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://mozilla/security/nss/releases/NSS_${underscoreVersion}_RTM/src/${pname}-${version}.tar.gz";
-    sha256 = "1ck0c4ikr0d747pn63h62b2iqzfgi0yzd25aw95hs9797hn519zs";
+    sha256 = "1725d0idf5zzqafdqfdn9vprc7ys2ywhv23sqn328di968xqnd3m";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f98396b40efe..17ee07f3f565 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12833,7 +12833,7 @@ in
   nss = lowPrio (callPackage ../development/libraries/nss { });
 
   # newer NSS version for newer firefox stable releases
-  nss_3_49_2 = callPackage ../development/libraries/nss/3_49_2.nix { };
+  nss_3_51 = callPackage ../development/libraries/nss/3_51.nix { };
 
   nssTools = nss.tools;
 
