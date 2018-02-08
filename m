From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cataclysm-dda-git: differentiate the version display from 0.C
Date: Thu, 08 Feb 2018 08:36:48 +0000
Message-ID: <34729.patch.5c325869dff3@nixpkgs.nixlore.dev>
In-Reply-To: <34729@nixpkgs.nixlore.dev>
References: <34729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34729/commits/5c325869dff36a3b5ec807fe145877ea483c05e1
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the version shown in the title was 0.C, not distinguishable
from the stable version.
---
 pkgs/games/cataclysm-dda/git.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 504a738c8b3b..9f3ac07ec6ba 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "PREFIX=$(out) LUA=1 TILES=1 SOUND=1 RELEASE=1 USE_HOME_DIR=1"
     "LANGUAGES=all"
+    "VERSION=git-${version}-${stdenv.lib.substring 0 8 src.rev}"
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     "NATIVE=osx CLANG=1"
   ];
