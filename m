From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nspr: 4.23 -> 4.24
Date: Wed, 12 Feb 2020 03:02:40 +0000
Message-ID: <79886.patch.57f79dbd5542@nixpkgs.nixlore.dev>
In-Reply-To: <79886@nixpkgs.nixlore.dev>
References: <79886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79886/commits/57f79dbd55422ac0b299ff14f05906a54db895b2
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 ++--
 pkgs/development/libraries/nspr/nspr_4_23.nix            | 4 ++--
 pkgs/top-level/all-packages.nix                          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 8f5f420712a7..8c1cdb9d5dd4 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -16,7 +16,7 @@
 # backports of newer libraries for stable firefox >= 70
 , nss_3_47_1
 , sqlite_3_30_1
-, nspr_4_23
+, nspr_4_24
 
 , debugBuild ? false
 
@@ -120,7 +120,7 @@ let
   ++ patches;
 
   nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_47_1 else nss;
-  nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_23 else nspr;
+  nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_24 else nspr;
   sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30_1 else sqlite;
 
 in
diff --git a/pkgs/development/libraries/nspr/nspr_4_23.nix b/pkgs/development/libraries/nspr/nspr_4_23.nix
index 23587cbef6b7..44195ce325ba 100644
--- a/pkgs/development/libraries/nspr/nspr_4_23.nix
+++ b/pkgs/development/libraries/nspr/nspr_4_23.nix
@@ -2,7 +2,7 @@
 , CoreServices ? null
 , buildPackages }:
 
-let version = "4.23"; in
+let version = "4.24"; in
 
 stdenv.mkDerivation {
   pname = "nspr";
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://mozilla/nspr/releases/v${version}/src/nspr-${version}.tar.gz";
-    sha256 = "193p6i2r6wvpb4i04a9pxbqkxcn8rbcmwl81m4yp5xgs6w8857ab";
+    sha256 = "1l0ksiny032jijgk0g76wf0kiq673i01izj7jrs2h5d1yq6rm9ch";
   };
 
   patches = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d766563ccd3..bdaf9225d5a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12809,7 +12809,7 @@ in
   };
 
   # newer nspr version for newer firefox stable releases
-  nspr_4_23 = callPackage ../development/libraries/nspr/nspr_4_23.nix {
+  nspr_4_24 = callPackage ../development/libraries/nspr/nspr_4_24.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
