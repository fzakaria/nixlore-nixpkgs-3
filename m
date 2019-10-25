From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderdoc: fix build for new qt infrastructure
Date: Fri, 25 Oct 2019 02:37:19 +0000
Message-ID: <71960.patch.5b607309c4ab@nixpkgs.nixlore.dev>
In-Reply-To: <71960@nixpkgs.nixlore.dev>
References: <71960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71960/commits/5b607309c4ab37c2acfb30b4385c5ee54259ae87
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/renderdoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
index 594429503a35..98170d369c4a 100644
--- a/pkgs/applications/graphics/renderdoc/default.nix
+++ b/pkgs/applications/graphics/renderdoc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig
+{ stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig
 , qtbase, qtx11extras, qtsvg, makeWrapper
 , vulkan-loader, xorg
 , python3, bison, pcre, automake, autoconf
@@ -11,7 +11,7 @@ let
     sha256 = "00ykqlzx1k9iwqjlc54kfch7cnzsj53hxn7ql70dj3rxqzrnadc0";
   };
 in
-stdenv.mkDerivation rec {
+mkDerivation rec {
   version = "1.4";
   pname = "renderdoc";
 
