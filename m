From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] sqlite_3_31_1: 3.30.1 -> 3.31.1
Date: Tue, 10 Mar 2020 20:48:37 +0000
Message-ID: <82280.patch.9067204b48fa@nixpkgs.nixlore.dev>
In-Reply-To: <82280@nixpkgs.nixlore.dev>
References: <82280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82280/commits/9067204b48fa4f0869354569ca176637e6337b72
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 ++--
 pkgs/development/libraries/sqlite/3-31-1.nix             | 6 +++---
 pkgs/top-level/all-packages.nix                          | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index e34d0ed3add5..0dd62e43b4d7 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -15,7 +15,7 @@
 
 # backports of newer libraries for stable firefox >= 70
 , nss_3_51
-, sqlite_3_30_1
+, sqlite_3_31_1
 , nspr_4_25
 , rustc_1_41
 , cargo_1_41
@@ -129,7 +129,7 @@ let
 
   nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_51 else nss;
   nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_25 else nspr;
-  sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30_1 else sqlite;
+  sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_31_1 else sqlite;
   rustc_pkg = if lib.versionAtLeast ffversion "73" then rustc_1_41 else rustc;
   cargo_pkg = if lib.versionAtLeast ffversion "73" then cargo_1_41 else cargo;
   cbindgen_pkg = if lib.versionAtLeast ffversion "73" then rust-cbindgen_0_1_13 else rust-cbindgen;
diff --git a/pkgs/development/libraries/sqlite/3-31-1.nix b/pkgs/development/libraries/sqlite/3-31-1.nix
index 5837361e01bc..f23d13fe13b7 100644
--- a/pkgs/development/libraries/sqlite/3-31-1.nix
+++ b/pkgs/development/libraries/sqlite/3-31-1.nix
@@ -10,12 +10,12 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sqlite";
-  version = "3.30.1";
+  version = "3.31.1";
 
   # NB! Make sure to update analyzer.nix src (in the same directory).
   src = fetchurl {
-    url = "https://sqlite.org/2019/sqlite-autoconf-${archiveVersion version}.tar.gz";
-    sha256 = "0q4f57a5995wz9c7dfiqy9zwl0kn0b900nxwinqa3llv13dm0nlc";
+    url = "https://sqlite.org/2020/sqlite-autoconf-${archiveVersion version}.tar.gz";
+    sha256 = "1bj936svd8i5g25xd1bj52hj4zca01fgl3sqkj86z9q5pkz4wa32";
   };
 
   outputs = [ "bin" "dev" "out" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17ee07f3f565..226051ed7bd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13707,7 +13707,7 @@ in
   stxxl = callPackage ../development/libraries/stxxl { parallel = true; };
 
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
-  sqlite_3_30_1 = callPackage ../development/libraries/sqlite/3-30-1.nix { };
+  sqlite_3_31_1 = callPackage ../development/libraries/sqlite/3-31-1.nix { };
 
   sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/analyzer.nix { });
 
