From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Updated after code review comments.
Date: Sun, 29 Jan 2017 19:36:14 +0000
Message-ID: <22275.patch.26227434e973@nixpkgs.nixlore.dev>
In-Reply-To: <22275@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275/commits/26227434e973481e29d4663f9f2d7ffb5ee74983
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/bashdb/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
index 14e1e75fc6a3..939b72acf9f2 100644
--- a/pkgs/development/tools/misc/bashdb/default.nix
+++ b/pkgs/development/tools/misc/bashdb/default.nix
@@ -1,10 +1,15 @@
 { stdenv, fetchurl }:
 
+let
+  basename = "bashdb-4.4-0.92";
+
+in
+
 stdenv.mkDerivation {
-  name = "bashdb-4.4-0.92";
+  name = basename;
 
   src = fetchurl {
-    url =  "mirror://sourceforge/sourceforge/bashdb/bashdb-4.4-0.92.tar.bz2";
+    url =  "mirror://sourceforge/bashdb/${basename}.tar.bz2";
     sha256 = "6a8c2655e04339b954731a0cb0d9910e2878e45b2fc08fe469b93e4f2dbaaf92";
   };
 
