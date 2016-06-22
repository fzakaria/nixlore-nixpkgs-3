From: "Johannes 'fish' Ziemke" <github@freigeist.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre: Fix postFixup script
Date: Wed, 22 Jun 2016 16:34:24 +0000
Message-ID: <16426.patch.1b34f4095e02@nixpkgs.nixlore.dev>
In-Reply-To: <16426@nixpkgs.nixlore.dev>
References: <16426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16426/commits/1b34f4095e0229163d787b8013e70174ca3fe6d2
X-GitHub-Login: discordianfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the shell globbing only resolved properly on linux.
---
 pkgs/development/libraries/pcre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index c56eef31961d..7b43845d23f7 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -41,7 +41,7 @@ in stdenv.mkDerivation rec {
     moveToOutput bin/pcre-config "$dev"
   ''
     + optionalString (variant != null) ''
-    ln -sf -t "$out/lib/" '${pcre.out}'/lib/libpcre{,posix}.so.*.*.*
+    ln -sf -t "$out/lib/" '${pcre.out}'/lib/libpcre{,posix}.{so.*.*.*,*dylib}
   '';
 
   crossAttrs = optionalAttrs (stdenv.cross.libc == "msvcrt") {
