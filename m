From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages: undefine LD per default in builder
Date: Fri, 08 Sep 2017 16:47:29 +0000
Message-ID: <29128.patch.fc96a80cdc72@nixpkgs.nixlore.dev>
In-Reply-To: <29128@nixpkgs.nixlore.dev>
References: <29128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29128/commits/fc96a80cdc72c3fb9df91e83e0a6b3ee9012ac1d
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CC Wrapper defines LD as 'ld', it interferes with MakeMaker
which wants to set LD to CC, but cannot.  This ensures that the Value
which is defined by the perl package itself takes precedence.
---
 pkgs/development/perl-modules/generic/builder.sh | 2 ++
 pkgs/top-level/perl-packages.nix                 | 3 ---
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index 9ee8be87c028..8e2d2f8d7cfd 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -39,6 +39,8 @@ postFixup() {
     fi
 }
 
+unset LD
+
 if test -n "$perlPreHook"; then
     eval "$perlPreHook"
 fi
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 475d456eb237..5be0d843c3c0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -746,7 +746,6 @@ let self = _self // overrides; _self = with self; {
       # Fix out of memory error on Perl 5.19.4 and later.
       ../development/perl-modules/boost-geometry-utils-fix-oom.patch
     ];
-    perlPreHook = "export LD=$CC";
   };
 
   BusinessHours = buildPerlPackage rec {
@@ -5128,7 +5127,6 @@ let self = _self // overrides; _self = with self; {
       url = "mirror://cpan/authors/id/A/AM/AMBS/${name}.tar.gz";
       sha256 = "1lmmfcjxvsvhn4f3v2lyylgr8dzcf5j7mnd1pkq3jc75dph724f5";
     };
-    perlPreHook = "export LD=$CC";
     meta = {
       description = "A tool to build C libraries";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
@@ -14231,7 +14229,6 @@ let self = _self // overrides; _self = with self; {
       url = "mirror://cpan/authors/id/A/AM/AMBS/${name}.tar.gz";
       sha256 = "0dig1zlglm8rwm8fhnz087lx6gixj9jx10kxn1fx3swdkfblhsmf";
     };
-    perlPreHook = "export LD=$CC";
     meta = {
       description = "Interface to read and parse BibTeX files";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
