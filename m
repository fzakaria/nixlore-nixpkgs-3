From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libiconv: Fix failure for darwin crossDrv
Date: Wed, 27 Apr 2016 09:58:48 +0000
Message-ID: <15021.patch.6c2b0fa812ca@nixpkgs.nixlore.dev>
In-Reply-To: <15021@nixpkgs.nixlore.dev>
References: <15021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15021/commits/6c2b0fa812ca5c9674851bfb1e79e0ebf38ade20
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not possible to cross-compile darwin.libiconv since it is a system
library.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37b0cf7b27a6..3d7aa817b566 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7726,7 +7726,6 @@ in
         else if stdenv.isDarwin then darwin.libiconv
         else libiconvReal ) // {
 	crossDrv = (if crossSystem.libc == "glibc" then libcCross.crossDrv
-      else if crossSystem.libc == "libSystem" then darwin.libiconv.crossDrv
       else libiconvReal.crossDrv); };
 
   libiconvReal = callPackage ../development/libraries/libiconv {
