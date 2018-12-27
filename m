From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] [cpan2nix] perlPackages.Socket: removed built-in
Date: Thu, 27 Dec 2018 17:14:44 +0000
Message-ID: <52983.patch.2b6efa66cb03@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983/commits/2b6efa66cb03382f0b817f3d8f402e1c4064ba09
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1a83bbeb1231..4ee3cd814818 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13573,21 +13573,7 @@ let
     buildInputs = [ TestWarn XMLParserLite ];
   };
 
-  Socket = buildPerlPackage {
-    name = "Socket-2.027";
-    src = fetchurl {
-      url = mirror://cpan/authors/id/P/PE/PEVANS/Socket-2.027.tar.gz;
-      sha256 = "1a725fbqx6bjzjf63bgs5wvzd20kffz1f94pbmv1670p9m4i270l";
-    };
-    postPatch = ''
-      # requires network access
-      rm t/getnameinfo.t t/getaddrinfo.t
-    '';
-    meta = {
-      description = "Networking constants and support functions";
-      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
-    };
-  };
+  Socket = null; # part of Perl 5.28
 
   Socket6 = buildPerlPackage rec {
     name = "Socket6-0.29";
