From: "goodwillcoding" <goodwillcoding@webhippo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add gobjectIntrospection to libgtop
Date: Sun, 06 Dec 2015 16:43:27 +0000
Message-ID: <11507.patch.d2292b44c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <11507@nixpkgs.nixlore.dev>
References: <11507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11507/commits/d2292b44c6f0092cdb71e2a5c42acaf393e9ee97
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgtop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
index b9ae43a7c8b9..2b704a6b22aa 100644
--- a/pkgs/development/libraries/libgtop/default.nix
+++ b/pkgs/development/libraries/libgtop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, glib, pkgconfig, perl, intltool }:
+{ stdenv, fetchurl, glib, pkgconfig, perl, intltool, gobjectIntrospection }:
 stdenv.mkDerivation {
   name = "libgtop-2.28.5";
 
@@ -7,6 +7,6 @@ stdenv.mkDerivation {
     sha256 = "0hik1aklcn79irgw1xf7d6cfkw8hzmy46r9jyfhp32aawisc24n8";
   };
 
-  propagatedBuildInputs = [ glib ];
+  propagatedBuildInputs = [ glib gobjectIntrospection ];
   nativeBuildInputs = [ pkgconfig perl intltool ];
 }
