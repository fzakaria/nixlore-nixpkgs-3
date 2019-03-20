From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.FileSlurp: 9999.25 -> 9999.26
Date: Wed, 20 Mar 2019 17:23:07 +0000
Message-ID: <57977.patch.da04cbf8bdba@nixpkgs.nixlore.dev>
In-Reply-To: <57977@nixpkgs.nixlore.dev>
References: <57977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57977/commits/da04cbf8bdbad1511c504e529316fa64b002130b
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 044fff3dedbc..f9f2de05cd9d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6015,13 +6015,11 @@ let
     };
   };
 
-  FileSlurp = buildPerlPackage {
-    name = "File-Slurp-9999.25";
-    # WARNING: check on next update if deprecation warning is gone
-    patches = [ ../development/perl-modules/File-Slurp/silence-deprecation.patch ];
+  FileSlurp = buildPerlPackage rec {
+    name = "File-Slurp-9999.26";
     src = fetchurl {
-      url = mirror://cpan/authors/id/C/CA/CAPOEIRAB/File-Slurp-9999.25.tar.gz;
-      sha256 = "1hg3bhf5m78d77p4174cnldd75ppyrvr5rkc8w289ihvwsx9gsn7";
+      url = "mirror://cpan/authors/id/C/CA/CAPOEIRAB/${name}.tar.gz";
+      sha256 = "1e278d25df46310a8d2cd0aca9b8c2703f1eae838a99a8cb91e96950e88e0930";
     };
     meta = {
       description = "Simple and Efficient Reading/Writing/Modifying of Complete Files";
