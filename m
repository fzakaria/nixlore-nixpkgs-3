From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/50] Remove kde4.libkvkontakte
Date: Sun, 19 Feb 2017 00:47:06 +0000
Message-ID: <22977.patch.82a5ddd4c321@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/82a5ddd4c321b3e621de0d961b1ea5565bff1542
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- No longer used
---
 .../libraries/libkvkontakte/default.nix       | 21 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/development/libraries/libkvkontakte/default.nix

diff --git a/pkgs/development/libraries/libkvkontakte/default.nix b/pkgs/development/libraries/libkvkontakte/default.nix
deleted file mode 100644
index e43116aebc19..000000000000
--- a/pkgs/development/libraries/libkvkontakte/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchgit, automoc4, cmake, pkgconfig, qjson, kdelibs }:
-
-stdenv.mkDerivation {
-  name = "libkvkontakte-1.0-pre20120103";
-
-  src = fetchgit {
-    url = git://anongit.kde.org/libkvkontakte;
-    rev = "4024f69cf54625dbe5dc2e2d811a996774a669ff";
-    sha256 = "1ly95bc72a4zjqhr03liciqpi2hp8x4gqzm4gzr8alfysv2jvxbb";
-  };
-
-  nativeBuildInputs = [ automoc4 cmake pkgconfig ];
-  buildInputs = [ qjson kdelibs ];
-
-  meta = {
-    homepage = https://projects.kde.org/projects/extragear/libs/libkvkontakte;
-    description = "KDE library for interaction with vkontakte.ru social network via its open API";
-    maintainers = [ stdenv.lib.maintainers.urkud ];
-    inherit (kdelibs.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5689d255164..37eab1e3b1d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16719,8 +16719,6 @@ with pkgs;
 
         krusader = callPackage ../applications/misc/krusader { };
 
-        libkvkontakte = callPackage ../development/libraries/libkvkontakte { };
-
         liblikeback = callPackage ../development/libraries/liblikeback { };
 
         massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
