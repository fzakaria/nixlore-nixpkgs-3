From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.mysql55: update download URL
Date: Wed, 29 Jun 2016 12:18:57 +0000
Message-ID: <16595.patch.47395a0bf13d@nixpkgs.nixlore.dev>
In-Reply-To: <16595@nixpkgs.nixlore.dev>
References: <16595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16595/commits/47395a0bf13d3444eb4944654852e2343c45421e
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point to the archive URL since the 5.5.48 release is not available
anymore on the main URL.
---
 pkgs/servers/sql/mysql/5.5.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql/5.5.x.nix b/pkgs/servers/sql/mysql/5.5.x.nix
index 8c288e54cd48..2fe0676de9b2 100644
--- a/pkgs/servers/sql/mysql/5.5.x.nix
+++ b/pkgs/servers/sql/mysql/5.5.x.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "5.5.48";
 
   src = fetchurl {
-    url = "mirror://mysql/MySQL-5.5/${name}.tar.gz";
+    url = "http://downloads.mysql.com/archives/get/file/${name}.tar.gz";
     sha256 = "10fpzvf6hxvqgaq8paiz8fvhcbbs4qnzqw0svq40bvlyhx2qfgyc";
   };
 
