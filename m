From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] unvanquished: drop unused lua input
Date: Mon, 21 Dec 2026 21:33:55 +0000
Message-ID: <605724.patch.c71b7f0c3907@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/c71b7f0c390755ead52d086273f7b71e4835cb64
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the cgame and sgame game logic modules link Lua, and the package
builds with BUILD_CGAME and BUILD_SGAME disabled. The lua5_2_compat
input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unvanquished/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index e907c722d4cb..ef48c14a251e 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -21,7 +21,6 @@
   libvorbis,
   libwebp,
   libx11,
-  lua5_2_compat,
   makeDesktopItem,
   ncurses,
   nettle,
@@ -158,7 +157,6 @@ stdenv.mkDerivation rec {
     zlib
     ncurses
     geoip
-    lua5_2_compat
     nettle
     curl
     sdl3
