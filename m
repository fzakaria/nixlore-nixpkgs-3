From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] [cpan2nix] perlPackages.ExtUtilsParseXS: removed built-in
Date: Thu, 27 Dec 2018 17:14:48 +0000
Message-ID: <52983.patch.1e5cee06d03a@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983/commits/1e5cee06d03adc3dca36ae1cefcb29f4da7f63cf
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dd3bfabe2da9..0ba13775a37e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5466,13 +5466,7 @@ let
     };
   };
 
-  ExtUtilsParseXS = buildPerlPackage rec {
-    name = "ExtUtils-ParseXS-3.35";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SM/SMUELLER/${name}.tar.gz";
-      sha256 = "077fqiyabydm8j34wxzxwxskyidh8nmwq9gskaxai8kq298z1pj1";
-    };
-  };
+  ExtUtilsParseXS = null; # part of Perl 5.28
 
   ExtUtilsPkgConfig = buildPerlPackage rec {
     name = "ExtUtils-PkgConfig-1.16";
