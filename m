From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Added typespeed package.
Date: Fri, 13 Jun 2014 18:13:19 +0000
Message-ID: <2931.patch.3d24aa0dbd61@nixpkgs.nixlore.dev>
In-Reply-To: <2931@nixpkgs.nixlore.dev>
References: <2931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2931/commits/3d24aa0dbd614de77336f3244e278983b25956d0
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/typespeed/builder.sh  |  2 ++
 pkgs/games/typespeed/default.nix | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/games/typespeed/builder.sh
 create mode 100644 pkgs/games/typespeed/default.nix

diff --git a/pkgs/games/typespeed/builder.sh b/pkgs/games/typespeed/builder.sh
new file mode 100644
index 000000000000..273fc55c7552
--- /dev/null
+++ b/pkgs/games/typespeed/builder.sh
@@ -0,0 +1,2 @@
+source $stdenv/setup
+genericBuild
diff --git a/pkgs/games/typespeed/default.nix b/pkgs/games/typespeed/default.nix
new file mode 100644
index 000000000000..8acb4de62b46
--- /dev/null
+++ b/pkgs/games/typespeed/default.nix
@@ -0,0 +1,12 @@
+{ stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation {
+  name = "typespeed-0.6.5";
+  builder = ./builder.sh;
+  buildInputs = [ ncurses ];
+  configureFlags = "--with-highscoredir=/tmp";
+  src = fetchurl {
+    url = http://typespeed.sourceforge.net/typespeed-0.6.5.tar.gz;
+    sha256 = "5c860385ceed8a60f13217cc0192c4c2b4705c3e80f9866f7d72ff306eb72961";
+  };
+}
