From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ncurses: add download url that is not ftp://
Date: Sat, 06 Jan 2018 04:17:40 +0000
Message-ID: <33506.patch.dfe10565d124@nixpkgs.nixlore.dev>
In-Reply-To: <33506@nixpkgs.nixlore.dev>
References: <33506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33506/commits/dfe10565d1242132d651e064e405b38c3fff7b81
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index b8c7ff2f07d2..f6f2ea35d2a4 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -18,7 +18,11 @@ stdenv.mkDerivation rec {
     url = "mirror://gnu/ncurses/${name}.tar.gz";
     sha256 = "0fsn7xis81za62afan0vvm38bvgzg5wfmv1m86flqcj0nj7jjilh";
   } else {
-    url = "ftp://ftp.invisible-island.net/ncurses/current/${name}.tgz";
+    urls = [
+      "http://mirror.jax.hugeserver.com/archlinux/other/ncurses/${name}.tgz"
+      "http://kuiper.mirrorservice.org/sites/lynx.invisible-island.net/ncurses/current/${name}.tgz"
+      "ftp://ftp.invisible-island.net/ncurses/current/${name}.tgz"
+      ];
     sha256 = "1cks4gsz4148jw6wpqia4w5jx7cfxr29g2kmpvp0ssmvwczh8dr4";
   });
 
