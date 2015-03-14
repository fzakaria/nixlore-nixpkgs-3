From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove Perl package Mac::SystemDirectory
Date: Sat, 14 Mar 2015 18:08:47 +0000
Message-ID: <6810.patch.90c04fcac337@nixpkgs.nixlore.dev>
In-Reply-To: <6810@nixpkgs.nixlore.dev>
References: <6810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6810/commits/90c04fcac337ea5e327016e1cc45c88be0334fa2
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3d7b6f6df88e..6fe3cd2f72fd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3794,7 +3794,6 @@ let self = _self // overrides; _self = with self; {
       url = mirror://cpan/authors/id/A/AD/ADAMK/File-HomeDir-1.00.tar.gz;
       sha256 = "85b94f3513093ec0a25b91f9f2571918519ae6f2b7a1e8546f8f78d09a877143";
     };
-    buildInputs = stdenv.lib.optional stdenv.isDarwin [ MacSystemDirectory ];
     propagatedBuildInputs = [ FileWhich ];
     meta = {
       description = "Find your home and other directories on any platform";
@@ -5430,18 +5429,6 @@ let self = _self // overrides; _self = with self; {
     inherit fetchurl buildPerlPackage stdenv DBDmysql;
   };
 
-  MacSystemDirectory = buildPerlPackage {
-    name = "Mac-SystemDirectory-0.06";
-    src = fetchurl {
-      url = mirror://cpan/authors/id/C/CH/CHANSEN/Mac-SystemDirectory-0.06.tar.gz;
-      sha256 = "d008e8c893f971bdb9e935e87e9f62e693d8532b01ed5b2dc89e915d9199b21f";
-    };
-    meta = {
-      description = "Locate Mac OS X Standard System Directories";
-      license = "perl";
-    };
-  };
-
   MailDKIM = buildPerlPackage rec {
     name = "Mail-DKIM-0.40";
     src = fetchurl {
