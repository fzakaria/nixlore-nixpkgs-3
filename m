From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] extract_url: remove PodChecker dependency
Date: Sat, 25 Aug 2018 13:27:57 +0000
Message-ID: <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624/commits/c61b0c1fd49460b3c7eb373482fbd9514a229fa6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems not to be necessary after all.
---
 pkgs/applications/misc/extract_url/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
index c401b1dccd90..389ac7dfb1fc 100644
--- a/pkgs/applications/misc/extract_url/default.nix
+++ b/pkgs/applications/misc/extract_url/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, makeWrapper, perl
-, PodChecker, MIMEtools, HTMLParser
+, MIMEtools, HTMLParser
 , cursesSupport ? true, CursesUI
 , uriFindSupport ? true, URIFind
 }:
@@ -21,7 +21,7 @@ in stdenv.mkDerivation rec {
     sha256 = "05589lp15jmcpbj4y9a3hmf6n2gsqrm4ybcyh3hd4j6pc7hmnhny";
   };
 
-  nativeBuildInputs = [ PodChecker makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ] ++ perlDeps;
 
   makeFlags = [ "prefix=$(out)" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff1f1635c72c..1bf8bd55a807 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2374,7 +2374,7 @@ with pkgs;
   ext4magic = callPackage ../tools/filesystems/ext4magic { };
 
   extract_url = callPackage ../applications/misc/extract_url {
-    inherit (perlPackages) PodChecker MIMEtools HTMLParser CursesUI URIFind;
+    inherit (perlPackages) MIMEtools HTMLParser CursesUI URIFind;
   };
 
   extundelete = callPackage ../tools/filesystems/extundelete { };
