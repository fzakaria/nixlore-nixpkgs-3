From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/50] Remove kde4.liblikeback
Date: Sun, 19 Feb 2017 00:47:07 +0000
Message-ID: <22977.patch.16d22f153637@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/16d22f153637f552b203588477f545df0dd85ee2
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- No longer used
---
 .../libraries/liblikeback/default.nix         | 20 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 22 deletions(-)
 delete mode 100644 pkgs/development/libraries/liblikeback/default.nix

diff --git a/pkgs/development/libraries/liblikeback/default.nix b/pkgs/development/libraries/liblikeback/default.nix
deleted file mode 100644
index 46f389ec7ada..000000000000
--- a/pkgs/development/libraries/liblikeback/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchgit, cmake, kdelibs, automoc4 }:
-
-stdenv.mkDerivation rec {
-  name = "liblikeback-20110103";
-
-  src = fetchgit {
-    url = git://anongit.kde.org/liblikeback.git;
-    rev = "eeb037ae16b6aad8d73cbd6f57198aa111a88628";
-    sha256 = "1p3c8hqfcbhjfyn1kj636kq52nb3vapfakmqvp2wklpljyq38f3z";
-  };
-
-  buildInputs = [ cmake kdelibs automoc4 ];
-
-  meta = {
-    description = "Simple feedback button/dialog for KDE 4.x applications";
-    homepage = https://projects.kde.org/projects/playground/libs/liblikeback;
-    maintainers = [ stdenv.lib.maintainers.urkud ];
-    inherit (kdelibs.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37eab1e3b1d4..b48e53abcad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16719,8 +16719,6 @@ with pkgs;
 
         krusader = callPackage ../applications/misc/krusader { };
 
-        liblikeback = callPackage ../development/libraries/liblikeback { };
-
         massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
 
         partitionManager = callPackage ../tools/misc/partition-manager { };
