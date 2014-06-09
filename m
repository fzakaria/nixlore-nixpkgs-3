From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Removed unneeded builder.sh.
Date: Mon, 09 Jun 2014 05:33:42 +0000
Message-ID: <2876.patch.150f6f9ee673@nixpkgs.nixlore.dev>
In-Reply-To: <2876@nixpkgs.nixlore.dev>
References: <2876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2876/commits/150f6f9ee6734dc9534d022766670b0ee046d952
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/typespeed/builder.sh  | 2 --
 pkgs/games/typespeed/default.nix | 1 -
 2 files changed, 3 deletions(-)
 delete mode 100644 pkgs/games/typespeed/builder.sh

diff --git a/pkgs/games/typespeed/builder.sh b/pkgs/games/typespeed/builder.sh
deleted file mode 100644
index 273fc55c7552..000000000000
--- a/pkgs/games/typespeed/builder.sh
+++ /dev/null
@@ -1,2 +0,0 @@
-source $stdenv/setup
-genericBuild
diff --git a/pkgs/games/typespeed/default.nix b/pkgs/games/typespeed/default.nix
index 8acb4de62b46..edb91e164fec 100644
--- a/pkgs/games/typespeed/default.nix
+++ b/pkgs/games/typespeed/default.nix
@@ -2,7 +2,6 @@
 
 stdenv.mkDerivation {
   name = "typespeed-0.6.5";
-  builder = ./builder.sh;
   buildInputs = [ ncurses ];
   configureFlags = "--with-highscoredir=/tmp";
   src = fetchurl {
