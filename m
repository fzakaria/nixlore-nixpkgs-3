From: "Eldar Tsraev" <elts@culab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cl-launch: change platforms to unix
Date: Wed, 07 Mar 2018 03:36:10 +0000
Message-ID: <36403.patch.c6fdf69d44d0@nixpkgs.nixlore.dev>
In-Reply-To: <36403@nixpkgs.nixlore.dev>
References: <36403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36403/commits/c6fdf69d44d0113d1dd654d86745f3fd51db2f55
X-GitHub-Login: elts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will alow to build / use cl-launch on other platforms
e.g. MacOS, FreeBSD
---
 pkgs/development/tools/misc/cl-launch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/cl-launch/default.nix b/pkgs/development/tools/misc/cl-launch/default.nix
index ffd668dbdeef..c245a32a06d9 100644
--- a/pkgs/development/tools/misc/cl-launch/default.nix
+++ b/pkgs/development/tools/misc/cl-launch/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation {
     description = ''Common Lisp launcher script'';
     license = stdenv.lib.licenses.llgpl21 ;
     maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
