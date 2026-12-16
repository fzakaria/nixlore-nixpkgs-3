From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] djvulibre: use bashNonInteractive instead of bash
Date: Wed, 16 Dec 2026 11:04:58 +0000
Message-ID: <603150.patch.21b9052c3e34@nixpkgs.nixlore.dev>
In-Reply-To: <603150@nixpkgs.nixlore.dev>
References: <603150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603150/commits/21b9052c3e349e22be420b41456d773351b97557
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only used to patch shebangs.
---
 pkgs/by-name/dj/djvulibre/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djvulibre/package.nix b/pkgs/by-name/dj/djvulibre/package.nix
index 20a500955528..901b5b06be3f 100644
--- a/pkgs/by-name/dj/djvulibre/package.nix
+++ b/pkgs/by-name/dj/djvulibre/package.nix
@@ -7,7 +7,7 @@
   libtiff,
   librsvg,
   libiconv,
-  bash,
+  bashNonInteractive,
   versionCheckHook,
   testers,
 }:
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libtiff
     libiconv
-    bash
+    bashNonInteractive
   ];
 
   enableParallelBuilding = true;
