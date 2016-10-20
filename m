From: "Willi Butz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-5_x: remove outdated file
Date: Thu, 20 Oct 2016 20:54:25 +0000
Message-ID: <19737.patch.d0f288e002ee@nixpkgs.nixlore.dev>
In-Reply-To: <19737@nixpkgs.nixlore.dev>
References: <19737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19737/commits/d0f288e002ee4a7ef9a375d9666a503c58c32e4e
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v5.nix | 12 ------------
 1 file changed, 12 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/v5.nix

diff --git a/pkgs/development/web/nodejs/v5.nix b/pkgs/development/web/nodejs/v5.nix
deleted file mode 100644
index 2398ae4e7392..000000000000
--- a/pkgs/development/web/nodejs/v5.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ stdenv, fetchurl, openssl, python, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool
-, callPackage
-}@args:
-
-import ./nodejs.nix (args // rec {
-  version = "5.12.0";
-  src = fetchurl {
-    url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
-    sha256 = "4f926373f11f2a25156eee1804ec012eb912c42e5d34fc2909889da22efdadfe";
-  };
-})
