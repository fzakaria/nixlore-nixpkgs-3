From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: switch from libressl to openssl
Date: Mon, 28 Dec 2026 21:56:45 +0000
Message-ID: <608682.patch.507a5d1113af@nixpkgs.nixlore.dev>
In-Reply-To: <608682@nixpkgs.nixlore.dev>
References: <608682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608682/commits/507a5d1113af7eef42ba988e349077d178efe2fd
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acme-client/package.nix b/pkgs/by-name/ac/acme-client/package.nix
index 973cd66c9e7e..943f2da1ee09 100644
--- a/pkgs/by-name/ac/acme-client/package.nix
+++ b/pkgs/by-name/ac/acme-client/package.nix
@@ -3,7 +3,7 @@
   gccStdenv,
   fetchurl,
   libbsd,
-  libressl,
+  openssl,
   pkg-config,
 }:
 
@@ -22,7 +22,7 @@ gccStdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libbsd
-    libressl
+    openssl
   ];
 
   makeFlags = [
