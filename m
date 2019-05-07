From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] kpmcore, partition-manager: deps/etc fixes
Date: Tue, 07 May 2019 06:15:51 +0000
Message-ID: <61077.patch.e481c64ee3c9@nixpkgs.nixlore.dev>
In-Reply-To: <61077@nixpkgs.nixlore.dev>
References: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077/commits/e481c64ee3c93a0ee2151b2b0e48f84ac16dfdf7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kpmcore/default.nix |  1 +
 pkgs/tools/misc/partition-manager/default.nix  | 12 ++++++------
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
index b17c9e8edb01..3323412cde16 100644
--- a/pkgs/development/libraries/kpmcore/default.nix
+++ b/pkgs/development/libraries/kpmcore/default.nix
@@ -20,6 +20,7 @@ in stdenv.mkDerivation rec {
     smartmontools
     parted # we only need the library
 
+    kdeFrameworks.kauth
     kdeFrameworks.kio
 
     utillinux # needs blkid (note that this is not provided by utillinux-compat)
diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
index 3b5aa6e8c1ea..51e58c36067b 100644
--- a/pkgs/tools/misc/partition-manager/default.nix
+++ b/pkgs/tools/misc/partition-manager/default.nix
@@ -1,7 +1,7 @@
 { mkDerivation, fetchurl, lib
-, extra-cmake-modules, kdoctools, wrapGAppsHook, wrapQtAppsHook
-, kconfig, kcrash, kinit, kpmcore
-, eject, libatasmart , utillinux, qtbase
+, extra-cmake-modules, kdoctools, wrapGAppsHook
+, kconfig, kcrash, kinit, kpmcore, kauth
+, eject, smartmontools, utillinux, qtbase
 }:
 
 let
@@ -17,11 +17,11 @@ in mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook wrapQtAppsHook ];
+  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
 
   # refer to kpmcore for the use of eject
-  buildInputs = [ eject libatasmart utillinux ];
-  propagatedBuildInputs = [ kconfig kcrash kinit kpmcore ];
+  buildInputs = [ eject smartmontools utillinux ];
+  propagatedBuildInputs = [ kauth kconfig kcrash kinit kpmcore ];
 
   meta = with lib; {
     description = "KDE Partition Manager";
