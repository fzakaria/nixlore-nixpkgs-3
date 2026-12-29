From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catgirl: switch from libretls to libressl
Date: Tue, 29 Dec 2026 00:14:27 +0000
Message-ID: <608741.patch.bda2b7f9756a@nixpkgs.nixlore.dev>
In-Reply-To: <608741@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741/commits/bda2b7f9756abd3da40f0835d9c29def12419d43
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
index fbe42bbe5c8c..bf771bb43a9c 100644
--- a/pkgs/by-name/ca/catgirl/package.nix
+++ b/pkgs/by-name/ca/catgirl/package.nix
@@ -2,7 +2,7 @@
   ctags,
   fetchurl,
   lib,
-  libretls,
+  libressl,
   openssl,
   ncurses,
   pkg-config,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    libretls
+    libressl
     openssl
     ncurses
   ];
