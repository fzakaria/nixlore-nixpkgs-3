From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: fix darwin build
Date: Sat, 19 Dec 2026 10:23:23 +0000
Message-ID: <604597.patch.bb9d5f54783f@nixpkgs.nixlore.dev>
In-Reply-To: <604597@nixpkgs.nixlore.dev>
References: <604597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604597/commits/bb9d5f54783f480338978d02a3de42bfc6256a44
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed upstream https://github.com/mozilla/nspr/commit/4aba599acc55f4a88e73b5901ea9d497d4577b4a

(cherry picked from commit 49644c1ff1748e7a216f2cafc7292a1ff902c254)
---
 pkgs/by-name/ns/nspr/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 681a8d373847..14046285e876 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -27,10 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     cd nspr
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure --replace '@executable_path/' "$out/lib/"
-    substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
   '';
 
   env.HOST_CC = "cc";
