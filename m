From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/73] fix: add cairo
Date: Tue, 26 Nov 2019 03:11:21 +0000
Message-ID: <74242.patch.0c63a5fcd99c@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/0c63a5fcd99c9916908b563d8ebdfa449753acc0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 02a69658eb79..1113e97f3304 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -25,7 +25,8 @@
   libxml2,
   gnome2,
   python3,
-  keybinder3 }:
+  keybinder3,
+  cairo }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
     atk
     cacert
+    cairo
     cinnamon-desktop
     cinnamon-menus
     cjs
