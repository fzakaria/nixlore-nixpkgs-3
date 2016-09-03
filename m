From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xapian-omega: 1.2.21 -> 1.4.0
Date: Sat, 03 Sep 2016 13:55:39 +0000
Message-ID: <18257.patch.6cd407de28c9@nixpkgs.nixlore.dev>
In-Reply-To: <18257@nixpkgs.nixlore.dev>
References: <18257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18257/commits/6cd407de28c98a9427617e8b9b0994a8fab5e8d8
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xapian-omega/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix          | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/xapian-omega/default.nix b/pkgs/tools/misc/xapian-omega/default.nix
index 19bbdceb09e5..c3798878f1b0 100644
--- a/pkgs/tools/misc/xapian-omega/default.nix
+++ b/pkgs/tools/misc/xapian-omega/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchurl, pkgconfig, xapian, perl, pcre, zlib }:
+{ stdenv, fetchurl, pkgconfig, xapian, perl, pcre, zlib, libmagic }:
 
 stdenv.mkDerivation rec {
   name = "xapian-omega-${version}";
-  version = "1.2.21";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "http://oligarchy.co.uk/xapian/${version}/xapian-omega-${version}.tar.xz";
-    sha256 = "0zjjr4ypanwrjkcpgi37d72v2jjcfwnw8lgddv0i7z2jf1fklbc6";
+    sha256 = "07s341m1csk4v7mc44mqrzc1nxpnmdkji9k1cirbx6q0nlshdz0h";
   };
 
-  buildInputs = [ pkgconfig xapian perl pcre zlib ];
+  buildInputs = [ pkgconfig xapian perl pcre zlib libmagic ];
 
   meta = with stdenv.lib; {
     description = "Indexer and CGI search front-end built on Xapian library";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c47d59069a2..f9d8fc3f1da9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9800,7 +9800,9 @@ in
     php = php56;
   };
 
-  xapian-omega = callPackage ../tools/misc/xapian-omega {};
+  xapian-omega = callPackage ../tools/misc/xapian-omega {
+    libmagic = file;
+  };
 
   xavs = callPackage ../development/libraries/xavs { };
 
