From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: use a different mirror / archive
Date: Fri, 11 May 2018 14:29:30 +0000
Message-ID: <40354.patch.686e2a83a8bb@nixpkgs.nixlore.dev>
In-Reply-To: <40354@nixpkgs.nixlore.dev>
References: <40354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40354/commits/686e2a83a8bb198cb532224d302bdaac7bd4eea6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ncurses version we use was taken down by upstream. Another mirror
that was added is now also unavailable.

This commit points to a new mirror on GitHub. The hash is however
different.

https://github.com/NixOS/nixpkgs/issues/35264
---
 pkgs/development/libraries/ncurses/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index f8a35e41cd61..707682b26158 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -17,14 +17,8 @@ stdenv.mkDerivation rec {
   name = "ncurses-${version}" + lib.optionalString (abiVersion == "5") "-abi5-compat";
 
   src = fetchurl {
-    urls = [
-      # Remove this mirror on next upgrade, it's only needed because upstream took ncurses-6.0-20171125.tgz down!
-      "http://bld1.alpinelinux.org/distfiles/v3.5/ncurses-${version}.tgz"
-
-      "ftp://ftp.invisible-island.net/ncurses/current/ncurses-${version}.tgz"
-      "https://invisible-mirror.net/archives/ncurses/current/ncurses-${version}.tgz"
-    ];
-    sha256 = "11adzj0k82nlgpfrflabvqn2m7fmhp2y6pd7ivmapynxqb9vvb92";
+    url = https://github.com/mirror/ncurses/archive/8d3ea9021573747ecd129228ba7782a03243f62c.tar.gz;
+    sha256 = "0pn5zksizs2h127zfxnf48f7f9ac4lgi6h8jhr1h8hl994s3bp32";
   };
 
   patches = lib.optional (!stdenv.cc.isClang) ./clang.patch;
