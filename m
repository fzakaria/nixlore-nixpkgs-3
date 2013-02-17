From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] Revert "w3m: fixing the build"
Date: Sun, 17 Feb 2013 22:58:06 +0000
Message-ID: <321.patch.0584c1c6930c@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/0584c1c6930cecbbb941ab084a73bfb964edeed6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0dc11d913c9b8a574811aa6863c039d687b3f0bb.

Somehow, I thought by hydra that w3m wasn't building fine.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0819cb49d88a..895d9db36c10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7868,7 +7868,6 @@ let
   vwm = callPackage ../applications/window-managers/vwm { };
 
   w3m = callPackage ../applications/networking/browsers/w3m {
-    stdenv = overrideInStdenv stdenv [ gnumake381 ];
     graphicsSupport = false;
   };
 
