From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pounce: switch from libretls to libressl
Date: Tue, 29 Dec 2026 00:14:28 +0000
Message-ID: <608741.patch.e53096280f00@nixpkgs.nixlore.dev>
In-Reply-To: <608741@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741/commits/e53096280f006f173593cbb87cb12dd565ecdf47
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pounce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index 71709003900e..f2192c1ce3a1 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  libretls,
+  libressl,
   openssl,
   fetchzip,
   pkg-config,
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    libretls
+    libressl
     openssl
     libxcrypt
   ];
