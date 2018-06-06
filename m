From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rPackages.KernSmooth: fix darwin build
Date: Wed, 06 Jun 2018 22:03:33 +0000
Message-ID: <41606.patch.e023f117f83d@nixpkgs.nixlore.dev>
In-Reply-To: <41606@nixpkgs.nixlore.dev>
References: <41606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41606/commits/e023f117f83d18195bae00ffbfe553184050b4f5
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the error:
    ld: library not found for -liconv
---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 82ebe2f15e49..7feb3e38b178 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -434,6 +434,7 @@ let
     dti = [ pkgs.which pkgs.xorg.xdpyinfo pkgs.imagemagick ];
     mzR = [ pkgs.netcdf ];
     cluster = [ pkgs.libiconv ];
+    KernSmooth = [ pkgs.libiconv ];
   };
 
   packagesRequireingX = [
