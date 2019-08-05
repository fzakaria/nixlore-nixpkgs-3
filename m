From: "Artem Vorotnikov" <artem@vorotnikov.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: fix to be compatible with wrapQtAppsHook
Date: Mon, 05 Aug 2019 09:29:58 +0000
Message-ID: <66044.patch.7f9e65dfe743@nixpkgs.nixlore.dev>
In-Reply-To: <66044@nixpkgs.nixlore.dev>
References: <66044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66044/commits/7f9e65dfe743bc450c42f8366df4190dbc113b5c
X-GitHub-Login: vorot93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref #65399
---
 pkgs/data/documentation/zeal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 63fe26f069c7..9bca390f96e2 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchFromGitHub, cmake, extra-cmake-modules, pkgconfig
-, qtbase, qtimageformats, qtwebkit, qtx11extras
+, qtbase, qtimageformats, qtwebkit, qtx11extras, mkDerivation
 , libarchive, libXdmcp, libpthreadstubs, xcbutilkeysyms  }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   name = "zeal-${version}";
   version = "0.6.1";
 
