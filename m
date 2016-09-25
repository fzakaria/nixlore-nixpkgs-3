From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vala_0_26: remove
Date: Sun, 25 Sep 2016 17:34:39 +0000
Message-ID: <18957.patch.4250aef713c3@nixpkgs.nixlore.dev>
In-Reply-To: <18957@nixpkgs.nixlore.dev>
References: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957/commits/4250aef713c3c7dd0c132d7b87981cb24797f506
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/0.26.nix | 30 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/compilers/vala/0.26.nix

diff --git a/pkgs/development/compilers/vala/0.26.nix b/pkgs/development/compilers/vala/0.26.nix
deleted file mode 100644
index 78cb850c3565..000000000000
--- a/pkgs/development/compilers/vala/0.26.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, flex, bison, libxslt
-, glib, libiconv, libintlOrEmpty
-}:
-
-let
-  major = "0.26";
-  minor = "2";
-  sha256 = "37f13f430c56a93b6dac85239084681fd8f31c407d386809c43bc2f2836e03c4";
-in
-stdenv.mkDerivation rec {
-  name = "vala-${major}.${minor}";
-
-  meta = {
-    description = "Compiler for GObject type system";
-    homepage = "http://live.gnome.org/Vala";
-    license = stdenv.lib.licenses.lgpl21Plus;
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = with stdenv.lib.maintainers; [ antono lethalman ];
-  };
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/vala/${major}/${name}.tar.xz";
-    inherit sha256;
-  };
-
-  nativeBuildInputs = [ pkgconfig flex bison libxslt ];
-
-  buildInputs = [ glib libiconv ]
-    ++ libintlOrEmpty;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efdc72453840..5208691ed19b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5813,8 +5813,6 @@ in
 
   vala_0_23 = callPackage ../development/compilers/vala/0.23.nix { };
 
-  vala_0_26 = callPackage ../development/compilers/vala/0.26.nix { };
-
   vala_0_28 = callPackage ../development/compilers/vala/0.28.nix { };
 
   vala_0_32 = callPackage ../development/compilers/vala/0.32.nix { };
