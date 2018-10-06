From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/70] [cpan2nix] perlPackages.PerlOSType: removed built-in
Date: Sat, 06 Oct 2018 10:51:45 +0000
Message-ID: <47964.patch.93795465a02f@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964/commits/93795465a02f753c7803c57ba6e972bb1cb8c5c7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 893d65f76ec0..35e642a05869 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12099,13 +12099,7 @@ let
     doCheck = false;
   };
 
-  PerlOSType = buildPerlPackage rec {
-    name = "Perl-OSType-1.010";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
-      sha256 = "1ch36kfjwm229xicb9k7b9fhisy58ihdr16vm8iwniymnna4kvg7";
-    };
-  };
+  PerlOSType = null; # part of Perl 5.26
 
   PerlTidy = buildPerlPackage rec {
     name = "Perl-Tidy-20180220";
