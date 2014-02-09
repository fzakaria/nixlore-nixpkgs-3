From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use gnome3.gconf for ibus-chewing.
Date: Sun, 09 Feb 2014 04:38:53 +0000
Message-ID: <1713.patch.4a52a4842f5b@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713/commits/4a52a4842f5b45d922fedc248475a353e8f1b768
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libchewing/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libchewing/default.nix b/pkgs/development/libraries/libchewing/default.nix
index a0caad0c2641..7416d5b619c3 100644
--- a/pkgs/development/libraries/libchewing/default.nix
+++ b/pkgs/development/libraries/libchewing/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl }:
 
 let
   pkgname = "libchewing";
@@ -11,4 +11,4 @@ in stdenv.mkDerivation {
     url = "https://chewing.googlecode.com/files/${pkgname}-${version}.tar.bz2";
     sha1 = "5ee3941f0f62fa14fbda53e1032970b04a7a88b7";
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c2f53434f20..ad235872cc19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1169,7 +1169,7 @@ let
 
   ibus_chewing = callPackage ../development/libraries/ibus-chewing {
     inherit (xlibs);
-    gconf = gnome.GConf;
+    gconf = gnome3.gconf;
   };
 
   icecast = callPackage ../servers/icecast { };
