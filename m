From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] leancrypto: more portable shared library removal
Date: Sat, 12 Dec 2026 15:20:42 +0000
Message-ID: <601400.patch.3c583a305f47@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3c583a305f4710c5a2f640334ad2d27727c0a88b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152042.jDS0_CWTyEG8ElB1B00OyVzkFLizoDimTEQ5iHlA3EI@z>

My mistake; with this it builds for me on aarch64-darwin.
---
 pkgs/by-name/le/leancrypto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index d584e9e56eab..10191121a067 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
 
   # Force static linking to optimize closure; see gnutls.
   postInstall = ''
-    rm "$out"/lib/*.so*
+    rm "$out"/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}*
   '';
 
   meta = {
