From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/70] [cpan2nix] perlPackages.UnicodeNormalize: removed built-in
Date: Sat, 06 Oct 2018 10:51:50 +0000
Message-ID: <47964.patch.8780d22f3dfc@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964/commits/8780d22f3dfcad76d414d0fb8cf8644f92acaebc
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5cd265dd58c6..c940e6b9f98d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16959,17 +16959,7 @@ let
     };
   };
 
-  UnicodeNormalize = buildPerlPackage rec {
-    name = "Unicode-Normalize-1.25";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KH/KHW/${name}.tar.gz";
-      sha256 = "00b33a75d3b356ade2e09391ea2d32fac881671c18b1eb26b9ca31273d5b046c";
-    };
-    meta = {
-      description = "Unicode Normalization Forms";
-      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
-    };
-  };
+  UnicodeNormalize = null; # part of Perl 5.26
 
   UnicodeString = buildPerlPackage rec {
     name = "Unicode-String-2.10";
