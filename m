From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/56] telepathy: Qt 5 infrastructure update
Date: Sat, 19 Dec 2015 23:26:57 +0000
Message-ID: <11839.patch.2dc00624437d@nixpkgs.nixlore.dev>
In-Reply-To: <11839@nixpkgs.nixlore.dev>
References: <11839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11839/commits/2dc00624437d186fd5c9e5ebea81382b2aeb0e2c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd92967d79d7..ec1de864c9af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8504,8 +8504,6 @@ let
 
   telepathy_qt = callPackage ../development/libraries/telepathy/qt { qtbase = qt4; };
 
-  telepathy_qt5 = telepathy_qt.override { qtbase = qt5.base; };
-
   tevent = callPackage ../development/libraries/tevent {
     python = python2;
   };
@@ -15826,6 +15824,7 @@ aliases = with self; rec {
   rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
   speedtest_cli = speedtest-cli;  # added 2015-02-17
   sqliteInteractive = sqlite-interactive;  # added 2014-12-06
+  telepathy_qt5 = qt5.telepathy;  # added 2015-12-19
   x11 = xlibsWrapper; # added 2015-09
   xf86_video_nouveau = xorg.xf86videonouveau; # added 2015-09
   xlibs = xorg; # added 2015-09
