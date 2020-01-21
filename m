From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nudoku: fix w/musl, disable nls
Date: Tue, 21 Jan 2020 17:09:17 +0000
Message-ID: <78190.patch.52332244bd96@nixpkgs.nixlore.dev>
In-Reply-To: <78190@nixpkgs.nixlore.dev>
References: <78190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78190/commits/52332244bd9626e36018b5c58b8df6d6b5111c43
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 027b93ae5f1efe713dc213d56f0f2e4d9858db54)
---
 pkgs/games/nudoku/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
index f70d3ec2d0ba..b76e967ebb63 100644
--- a/pkgs/games/nudoku/default.nix
+++ b/pkgs/games/nudoku/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig gettext ];
   buildInputs = [ ncurses ];
 
+  configureFlags = stdenv.lib.optional stdenv.hostPlatform.isMusl "--disable-nls";
+
   meta = with stdenv.lib; {
     description = "An ncurses based sudoku game";
     homepage = "http://jubalh.github.io/nudoku/";
