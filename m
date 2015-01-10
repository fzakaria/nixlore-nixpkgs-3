From: "Massimo Zaniboni" <massimo.zaniboni@asterisell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] redmine: use libc libciconv implementation on Linux.
Date: Sat, 10 Jan 2015 15:14:08 +0000
Message-ID: <5690.patch.a3ed55b99aab@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/a3ed55b99aab69257b79d178b96daa98566a7f25
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32f9644943e8772b33a58a4f7105b3dc7f38723d)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/applications/version-management/redmine/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
index 4655a16671ee..a4254384e5b8 100644
--- a/pkgs/applications/version-management/redmine/default.nix
+++ b/pkgs/applications/version-management/redmine/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ruby, rubyLibs, libiconv, libxslt, libxml2, pkgconfig, libffi, imagemagickBig, postgresql }:
+{ stdenv, fetchurl, ruby, rubyLibs, libiconv, libiconvOrNull, libiconvOrLibc, libxslt, libxml2, pkgconfig, libffi, glibc, imagemagickBig, postgresql }:
 
 let
   gemspec = map (gem: fetchurl { url=gem.url; sha256=gem.hash; }) (import ./Gemfile.nix);
@@ -25,7 +25,9 @@ in stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    ruby rubyLibs.bundler libiconv libxslt libxml2 pkgconfig libffi
+    ruby rubyLibs.bundler 
+  ] ++ (if (libiconvOrNull != null) then [libiconv] else []) ++ [
+    libxslt libxml2 pkgconfig libffi
     imagemagickBig postgresql
   ];
 
@@ -46,7 +48,7 @@ in stdenv.mkDerivation rec {
 
     bundle config build.nokogiri \
       --use-system-libraries \
-      --with-iconv-dir=${libiconv} \
+      --with-iconv-dir=${libiconvOrLibc} \
       --with-xslt-dir=${libxslt} \
       --with-xml2-dir=${libxml2} \
       --with-pkg-config \
