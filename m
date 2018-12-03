From: "David Johnson" <djohnson.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Prefer disable optimization
Date: Mon, 03 Dec 2018 16:59:44 +0000
Message-ID: <51464.patch.8d5d9300c922@nixpkgs.nixlore.dev>
In-Reply-To: <51464@nixpkgs.nixlore.dev>
References: <51464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51464/commits/8d5d9300c922b64221768f5539f01f0235983eec
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer `--disable-optimization` for reasons of portability.
---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index dd1e3bcce712..3dac20198116 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -260,7 +260,7 @@ rec {
   buildStrictly = pkg: buildFromSdist (failOnAllWarnings pkg);
 
   /* Disable core optimizations, significantly speeds up build time */
-  disableCoreOpts = pkg: appendConfigureFlags pkg ["--ghc-options=-O0"];
+  disableCoreOpts = pkg: appendConfigureFlag pkg "--disable-optimization";
 
   /* Turn on most of the compiler warnings and fail the build if any
      of them occur. */
