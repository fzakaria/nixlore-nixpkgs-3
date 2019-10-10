From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] perlPackages.FileSlurp: remove obsolete patch
Date: Thu, 10 Oct 2019 22:25:10 +0000
Message-ID: <70938.patch.5894c3c7844c@nixpkgs.nixlore.dev>
In-Reply-To: <70938@nixpkgs.nixlore.dev>
References: <70938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70938/commits/5894c3c7844cc230a9c8a407cf5d3d6d2ceae165
X-GitHub-Login: nixkoenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FileSlurp no longer uses syswrite

cc @srhb as initial author:

 * https://github.com/NixOS/nixpkgs/commit/ce019a511b155e0ae2c0d76e875e23110033d8af
---
 .../perl-modules/File-Slurp/silence-deprecation.patch  | 10 ----------
 pkgs/top-level/perl-packages.nix                       |  2 --
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/development/perl-modules/File-Slurp/silence-deprecation.patch

diff --git a/pkgs/development/perl-modules/File-Slurp/silence-deprecation.patch b/pkgs/development/perl-modules/File-Slurp/silence-deprecation.patch
deleted file mode 100644
index 7b513f21a29f..000000000000
--- a/pkgs/development/perl-modules/File-Slurp/silence-deprecation.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- File-Slurp-9999.19.orig/lib/File/Slurp.pm	2011-05-30 21:58:53.000000000 +0200
-+++ File-Slurp-9999.19/lib/File/Slurp.pm	2017-04-28 10:05:59.047681755 +0200
-@@ -4,6 +4,7 @@
- 
- use strict;
- use warnings ;
-+no warnings 'deprecated';
- 
- use Carp ;
- use Exporter ;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1306fb7f5afe..19d6ea64902e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5989,8 +5989,6 @@ let
 
   FileSlurp = buildPerlPackage {
     name = "File-Slurp-9999.26";
-    # WARNING: check on next update if deprecation warning is gone
-    patches = [ ../development/perl-modules/File-Slurp/silence-deprecation.patch ];
     src = fetchurl {
       url = mirror://cpan/authors/id/C/CA/CAPOEIRAB/File-Slurp-9999.26.tar.gz;
       sha256 = "0c09ivl50sg9j75si6cahfp1wgvhqawakb6h5j6hlca6vwjqs9qy";
