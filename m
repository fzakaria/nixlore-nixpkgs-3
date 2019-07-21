From: "Tim Otten" <totten@civicrm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mysql80: cleanup pname, url, homepage
Date: Sun, 21 Jul 2019 12:32:11 +0000
Message-ID: <65221.patch.8b2f802e940d@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221/commits/8b2f802e940dbc7b5a7a9cc3fb2d9dfeeee1a08d
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/8.0.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 5b93712648dd..bed906548d8c 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -7,11 +7,11 @@
 
 let
 self = stdenv.mkDerivation rec {
-  name = "mysql-${version}";
+  pname = "mysql";
   version = "8.0.16";
 
   src = fetchurl {
-    url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/mysql-8.0.16.tar.gz";
+    url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/${pname}-${version}.tar.gz";
     sha256 = "1spa6lkvgww4si0yjs0w4cpyr99gmmvvidsp53gbp2yw42cyi7wd";
   };
 
@@ -83,7 +83,7 @@ self = stdenv.mkDerivation rec {
   };
 
   meta = with stdenv.lib; {
-    homepage = https://www.mysql.com/;
+    homepage = "https://www.mysql.com/";
     description = "The world's most popular open source database";
     platforms = platforms.unix;
     license = with licenses; [
