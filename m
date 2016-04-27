From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libiconv: Only add crossDrv if crossSystem is defined
Date: Wed, 27 Apr 2016 09:58:50 +0000
Message-ID: <15021.patch.c515c022e74a@nixpkgs.nixlore.dev>
In-Reply-To: <15021@nixpkgs.nixlore.dev>
References: <15021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15021/commits/c515c022e74a7fba59d24178084d9450fbbdd7f9
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find-tarballs.nix was failing withing this fix
---
 pkgs/top-level/all-packages.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14e411a5410f..17297790ff2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7724,9 +7724,12 @@ in
   # standalone libiconv, just in case you want it
   libiconv = (if stdenv.isGlibc then stdenv.cc.libc
         else if stdenv.isDarwin then darwin.libiconv
-        else libiconvReal ) // {
-	crossDrv = (if crossSystem.libc == "glibc" then libcCross
-      else libiconvReal.crossDrv); };
+        else libiconvReal ) //
+	stdenv.lib.optionalAttrs (crossSystem != null)
+	{
+        crossDrv = (if crossSystem.libc == "glibc" then libcCross
+	            else libiconvReal.crossDrv);
+        };
 
   libiconvReal = callPackage ../development/libraries/libiconv {
     fetchurl = fetchurlBoot;
