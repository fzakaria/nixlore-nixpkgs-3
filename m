From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Oops, typespeed branch got merged somehow. Removed.
Date: Fri, 13 Jun 2014 18:13:21 +0000
Message-ID: <2931.patch.57450acaca1c@nixpkgs.nixlore.dev>
In-Reply-To: <2931@nixpkgs.nixlore.dev>
References: <2931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2931/commits/57450acaca1c4a15c2617538b811acbd052c9cf3
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/typespeed/builder.sh  |  2 --
 pkgs/games/typespeed/default.nix | 12 ------------
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/games/typespeed/builder.sh
 delete mode 100644 pkgs/games/typespeed/default.nix

diff --git a/pkgs/games/typespeed/builder.sh b/pkgs/games/typespeed/builder.sh
deleted file mode 100644
index 273fc55c7552..000000000000
--- a/pkgs/games/typespeed/builder.sh
+++ /dev/null
@@ -1,2 +0,0 @@
-source $stdenv/setup
-genericBuild
diff --git a/pkgs/games/typespeed/default.nix b/pkgs/games/typespeed/default.nix
deleted file mode 100644
index 8acb4de62b46..000000000000
--- a/pkgs/games/typespeed/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ stdenv, fetchurl, ncurses }:
-
-stdenv.mkDerivation {
-  name = "typespeed-0.6.5";
-  builder = ./builder.sh;
-  buildInputs = [ ncurses ];
-  configureFlags = "--with-highscoredir=/tmp";
-  src = fetchurl {
-    url = http://typespeed.sourceforge.net/typespeed-0.6.5.tar.gz;
-    sha256 = "5c860385ceed8a60f13217cc0192c4c2b4705c3e80f9866f7d72ff306eb72961";
-  };
-}
