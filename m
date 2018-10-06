From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/70] [cpan2nix] perlPackages.CPANMetaYAML: removed built-in
Date: Sat, 06 Oct 2018 10:51:34 +0000
Message-ID: <47964.patch.877253bb2485@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964/commits/877253bb2485c7dfd03b2a4107faafc95fe9cdbe
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 789e3543f546..05e1395f9b42 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2812,19 +2812,7 @@ let
 
   CPANMetaRequirements = null; # part of Perl 5.26
 
-  CPANMetaYAML = buildPerlPackage rec {
-    name = "CPAN-Meta-YAML-0.018";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
-      sha256 = "150jh9l7baddl2587m23qs2l0pb395qsx9bhsgdsnn6y9k4zgjik";
-    };
-    doCheck = true;
-    meta = {
-      homepage = https://github.com/dagolden/CPAN-Meta-YAML;
-      description = "Read and write a subset of YAML for CPAN Meta files";
-      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
-    };
-  };
+  CPANMetaYAML = null; # part of Perl 5.26
 
   CPANPerlReleases = buildPerlPackage rec {
     name = "CPAN-Perl-Releases-3.74";
