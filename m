From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] sqlite: 3.30 -> 3.30.1
Date: Wed, 12 Feb 2020 03:02:39 +0000
Message-ID: <79886.patch.a013506910bd@nixpkgs.nixlore.dev>
In-Reply-To: <79886@nixpkgs.nixlore.dev>
References: <79886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79886/commits/a013506910bd4579afbe9782ec9846eaa68126ed
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 ++--
 pkgs/development/libraries/sqlite/3-30.nix               | 4 ++--
 pkgs/top-level/all-packages.nix                          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index a6d57ae8edd5..8f5f420712a7 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -15,7 +15,7 @@
 
 # backports of newer libraries for stable firefox >= 70
 , nss_3_47_1
-, sqlite_3_30
+, sqlite_3_30_1
 , nspr_4_23
 
 , debugBuild ? false
@@ -121,7 +121,7 @@ let
 
   nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_47_1 else nss;
   nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_23 else nspr;
-  sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30 else sqlite;
+  sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30_1 else sqlite;
 
 in
 
diff --git a/pkgs/development/libraries/sqlite/3-30.nix b/pkgs/development/libraries/sqlite/3-30.nix
index 529b3ba9e71f..5837361e01bc 100644
--- a/pkgs/development/libraries/sqlite/3-30.nix
+++ b/pkgs/development/libraries/sqlite/3-30.nix
@@ -10,12 +10,12 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sqlite";
-  version = "3.30.0";
+  version = "3.30.1";
 
   # NB! Make sure to update analyzer.nix src (in the same directory).
   src = fetchurl {
     url = "https://sqlite.org/2019/sqlite-autoconf-${archiveVersion version}.tar.gz";
-    sha256 = "0n7w839y55dc3qqf2zv8xk6238cc6mpx24q4w5amwic7g96cza70";
+    sha256 = "0q4f57a5995wz9c7dfiqy9zwl0kn0b900nxwinqa3llv13dm0nlc";
   };
 
   outputs = [ "bin" "dev" "out" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b853f1bb9955..2d766563ccd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13690,7 +13690,7 @@ in
   stxxl = callPackage ../development/libraries/stxxl { parallel = true; };
 
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
-  sqlite_3_30 = callPackage ../development/libraries/sqlite/3-30.nix { };
+  sqlite_3_30_1 = callPackage ../development/libraries/sqlite/3-30-1.nix { };
 
   sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/analyzer.nix { });
 
