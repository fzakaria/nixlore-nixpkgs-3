From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] perlPackages.BerkeleyDB: fix db dependency
Date: Tue, 22 May 2018 01:19:54 +0000
Message-ID: <40906.patch.2bbe58c17ea9@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906/commits/2bbe58c17ea91d02ffce7502f571c2014b926b6f
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression introduced in 4b06383.
---
 doc/languages-frameworks/perl.xml                    | 2 +-
 pkgs/development/perl-modules/BerkeleyDB/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
index 2fe64999e139..5eec8b78714f 100644
--- a/doc/languages-frameworks/perl.xml
+++ b/doc/languages-frameworks/perl.xml
@@ -109,7 +109,7 @@ buildPerlPackage rec {
   };
 
   preConfigure = ''
-    echo "LIB = ${db}/lib" > config.in
+    echo "LIB = ${db.lib}/lib" > config.in
     echo "INCLUDE = ${db}/include" >> config.in
   '';
 }
diff --git a/pkgs/development/perl-modules/BerkeleyDB/default.nix b/pkgs/development/perl-modules/BerkeleyDB/default.nix
index a6af84a6581d..4eeb574ed678 100644
--- a/pkgs/development/perl-modules/BerkeleyDB/default.nix
+++ b/pkgs/development/perl-modules/BerkeleyDB/default.nix
@@ -9,7 +9,7 @@ buildPerlPackage rec {
   };
 
   preConfigure = ''
-    echo "LIB = ${db}/lib" > config.in
+    echo "LIB = ${db.lib}/lib" > config.in
     echo "INCLUDE = ${db}/include" >> config.in
   '';
 }
