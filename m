From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cd-hit: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:09 +0000
Message-ID: <605533.patch.a70b5970a5bc@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/a70b5970a5bcc37da6d42cf3e0135f0fc7cb4b3c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/cd/cd-hit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cd-hit/package.nix b/pkgs/by-name/cd/cd-hit/package.nix
index 819357235139..9e4e9313f6a2 100644
--- a/pkgs/by-name/cd/cd-hit/package.nix
+++ b/pkgs/by-name/cd/cd-hit/package.nix
@@ -26,11 +26,13 @@ stdenv.mkDerivation rec {
     perlPackages.ImageMagick
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
-    zlib
     makeWrapper
   ];
-  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
+  buildInputs = [ zlib ] ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}c++" # remove once https://github.com/weizhongli/cdhit/pull/114 is merged
