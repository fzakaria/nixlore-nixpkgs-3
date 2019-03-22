From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.FileSlurp: remove obsolete patch
Date: Fri, 22 Mar 2019 19:01:23 +0000
Message-ID: <58135.patch.ce019a511b15@nixpkgs.nixlore.dev>
In-Reply-To: <58135@nixpkgs.nixlore.dev>
References: <58135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58135/commits/ce019a511b155e0ae2c0d76e875e23110033d8af
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FileSlurp no longer uses syswrite
---
 pkgs/top-level/perl-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d4f86dd02180..196b0694fedf 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6031,8 +6031,6 @@ let
 
   FileSlurp = buildPerlPackage {
     name = "File-Slurp-9999.26";
-    # WARNING: check on next update if deprecation warning is gone
-    patches = [ ../development/perl-modules/File-Slurp/silence-deprecation.patch ];
     src = fetchurl {
       url = mirror://cpan/authors/id/C/CA/CAPOEIRAB/File-Slurp-9999.26.tar.gz;
       sha256 = "0c09ivl50sg9j75si6cahfp1wgvhqawakb6h5j6hlca6vwjqs9qy";
