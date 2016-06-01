From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] accountsservice: convert patch to default format
Date: Wed, 01 Jun 2016 11:45:57 +0000
Message-ID: <15893.patch.cdaf55a9613c@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893/commits/cdaf55a9613caeb7d3bc9f01fb8dded76db91fe4
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/accountsservice/default.nix        | 1 -
 .../libraries/accountsservice/no-create-dirs.patch            | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/accountsservice/default.nix b/pkgs/development/libraries/accountsservice/default.nix
index 83e3a0b2c590..cfdbfe029815 100644
--- a/pkgs/development/libraries/accountsservice/default.nix
+++ b/pkgs/development/libraries/accountsservice/default.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation rec {
                      "--localstatedir=/var" ];
 
   patches = [ ./no-create-dirs.patch ];
-  patchFlags = "-p0";
   
   preFixup = ''
     wrapProgram "$out/libexec/accounts-daemon" \
diff --git a/pkgs/development/libraries/accountsservice/no-create-dirs.patch b/pkgs/development/libraries/accountsservice/no-create-dirs.patch
index a0c7ca23598f..f26f5c738227 100644
--- a/pkgs/development/libraries/accountsservice/no-create-dirs.patch
+++ b/pkgs/development/libraries/accountsservice/no-create-dirs.patch
@@ -1,5 +1,5 @@
---- src/Makefile.in.orig	2014-04-23 22:30:00.276005326 +0200
-+++ src/Makefile.in	2014-04-23 22:30:16.809409113 +0200
+--- a/src/Makefile.in	2014-04-23 22:30:00.276005326 +0200
++++ b/src/Makefile.in	2014-04-23 22:30:16.809409113 +0200
 @@ -881,8 +881,8 @@
  	gdbus-codegen --generate-c-code accounts-user-generated --c-namespace Accounts --interface-prefix=org.freedesktop.Accounts. $(top_srcdir)/data/org.freedesktop.Accounts.User.xml
  
