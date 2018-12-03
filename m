From: "David Johnson" <djohnson.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Rename function
Date: Mon, 03 Dec 2018 16:59:45 +0000
Message-ID: <51464.patch.54ca7e3817f7@nixpkgs.nixlore.dev>
In-Reply-To: <51464@nixpkgs.nixlore.dev>
References: <51464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51464/commits/54ca7e3817f7c759ebd0241123d446a959514239
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name function `disableOptimization`
---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 3dac20198116..e3b73641989a 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -260,7 +260,7 @@ rec {
   buildStrictly = pkg: buildFromSdist (failOnAllWarnings pkg);
 
   /* Disable core optimizations, significantly speeds up build time */
-  disableCoreOpts = pkg: appendConfigureFlag pkg "--disable-optimization";
+  disableOptimization = pkg: appendConfigureFlag pkg "--disable-optimization";
 
   /* Turn on most of the compiler warnings and fail the build if any
      of them occur. */
