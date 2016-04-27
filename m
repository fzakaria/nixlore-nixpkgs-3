From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libiconv: Fix cross-compilation with linux target
Date: Wed, 27 Apr 2016 09:58:49 +0000
Message-ID: <15021.patch.328ce9f77f84@nixpkgs.nixlore.dev>
In-Reply-To: <15021@nixpkgs.nixlore.dev>
References: <15021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15021/commits/328ce9f77f84231bc6e9c023602ff8b818d1a01e
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d7aa817b566..14e411a5410f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7725,7 +7725,7 @@ in
   libiconv = (if stdenv.isGlibc then stdenv.cc.libc
         else if stdenv.isDarwin then darwin.libiconv
         else libiconvReal ) // {
-	crossDrv = (if crossSystem.libc == "glibc" then libcCross.crossDrv
+	crossDrv = (if crossSystem.libc == "glibc" then libcCross
       else libiconvReal.crossDrv); };
 
   libiconvReal = callPackage ../development/libraries/libiconv {
