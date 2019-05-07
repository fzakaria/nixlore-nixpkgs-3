From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libsForQt5.kpmcore: new deps, see release notes
Date: Tue, 07 May 2019 06:15:49 +0000
Message-ID: <61077.patch.b6cf8e6cafc9@nixpkgs.nixlore.dev>
In-Reply-To: <61077@nixpkgs.nixlore.dev>
References: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077/commits/b6cf8e6cafc9971108f8f7e83b9b5baa768f243f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utillinux apparently isn't new enough? :(
---
 pkgs/development/libraries/kpmcore/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
index a53bec5553aa..b17c9e8edb01 100644
--- a/pkgs/development/libraries/kpmcore/default.nix
+++ b/pkgs/development/libraries/kpmcore/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, extra-cmake-modules
-, qtbase, kdeFrameworks
-, libatasmart, parted
+, qtbase, qca-qt5, kdeFrameworks
+, smartmontools, parted
 , utillinux }:
 
 let
@@ -16,8 +16,8 @@ in stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    qtbase
-    libatasmart
+    qtbase qca-qt5
+    smartmontools
     parted # we only need the library
 
     kdeFrameworks.kio
