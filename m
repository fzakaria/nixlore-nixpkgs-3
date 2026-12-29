From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catgirl: switch from libretls to libressl
Date: Tue, 29 Dec 2026 00:14:27 +0000
Message-ID: <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
In-Reply-To: <608741@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741/commits/b8c97223e32eca3b7e88e8bce1bf39173b43fc1c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirl/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
index fbe42bbe5c8c..8a6852fb75e3 100644
--- a/pkgs/by-name/ca/catgirl/package.nix
+++ b/pkgs/by-name/ca/catgirl/package.nix
@@ -2,8 +2,7 @@
   ctags,
   fetchurl,
   lib,
-  libretls,
-  openssl,
+  libressl,
   ncurses,
   pkg-config,
   stdenv,
@@ -19,13 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # catgirl's configure script uses pkg-config --variable exec_prefix openssl
-  # to discover the install location of the openssl(1) utility. exec_prefix
-  # is the "out" output of openssl in our case (where the libraries are
+  # to discover the install location of the libressl(1) utility. exec_prefix
+  # is the "out" output of libressl in our case (where the libraries are
   # installed), so we need to fix this up.
   postConfigure = ''
     substituteInPlace config.mk --replace-fail \
-      "$($PKG_CONFIG --variable exec_prefix openssl)" \
-      "${lib.getBin openssl}"
+      "$($PKG_CONFIG --variable exec_prefix libressl)" \
+      "${lib.getBin libressl}"
   '';
 
   nativeBuildInputs = [
@@ -33,8 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    libretls
-    openssl
+    libressl
     ncurses
   ];
   strictDeps = true;
