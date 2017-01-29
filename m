From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Using recursive attribute set, rather than a let.
Date: Sun, 29 Jan 2017 19:36:15 +0000
Message-ID: <22275.patch.7415f2ddb720@nixpkgs.nixlore.dev>
In-Reply-To: <22275@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275/commits/7415f2ddb720584b707092db0ed7d38f8ebdcdf3
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/bashdb/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
index 939b72acf9f2..4c0ca97ad505 100644
--- a/pkgs/development/tools/misc/bashdb/default.nix
+++ b/pkgs/development/tools/misc/bashdb/default.nix
@@ -1,15 +1,10 @@
 { stdenv, fetchurl }:
 
-let
-  basename = "bashdb-4.4-0.92";
-
-in
-
-stdenv.mkDerivation {
-  name = basename;
+stdenv.mkDerivation rec {
+  name = "bashdb-4.4-0.92";
 
   src = fetchurl {
-    url =  "mirror://sourceforge/bashdb/${basename}.tar.bz2";
+    url =  "mirror://sourceforge/bashdb/${name}.tar.bz2";
     sha256 = "6a8c2655e04339b954731a0cb0d9910e2878e45b2fc08fe469b93e4f2dbaaf92";
   };
 
