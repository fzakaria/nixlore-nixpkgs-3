From: "Sean Bartell" <yotann@yotann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nc6: remove
Date: Fri, 28 Oct 2016 16:00:11 +0000
Message-ID: <19949.patch.64b1fe26a77b@nixpkgs.nixlore.dev>
In-Reply-To: <19949@nixpkgs.nixlore.dev>
References: <19949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19949/commits/64b1fe26a77bd90384752b0124d7f0d6aa393b56
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download sources are gone and the program is obsolete now that
the popular versions of netcat support IPv6. See:
http://www.deepspace6.net/projects/netcat6.html
---
 pkgs/tools/networking/nc6/default.nix | 18 ------------------
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/tools/networking/nc6/default.nix

diff --git a/pkgs/tools/networking/nc6/default.nix b/pkgs/tools/networking/nc6/default.nix
deleted file mode 100644
index 9c0979294715..000000000000
--- a/pkgs/tools/networking/nc6/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "nc6-1.0";
-
-  src = fetchurl {
-    urls = [
-      ftp://ftp.deepspace6.net/pub/ds6/sources/nc6/nc6-1.0.tar.bz2
-      http://fossies.org/linux/privat/nc6-1.0.tar.bz2
-    ];
-    sha256 = "01l28zv1yal58ilfnz6albdzqqxzsx3a58vmc14r9gv0bahffdgb";
-  };
-
-  meta = {
-    description = "A netcat implementation with IPv6 support";
-    homepage = http://www.deepspace6.net/projects/netcat6.html;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62727cf83b12..e3b9b25c91d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2783,8 +2783,6 @@ in
 
   nco = callPackage ../development/libraries/nco { };
 
-  nc6 = callPackage ../tools/networking/nc6 { };
-
   ncftp = callPackage ../tools/networking/ncftp { };
 
   ncompress = callPackage ../tools/compression/ncompress { };
