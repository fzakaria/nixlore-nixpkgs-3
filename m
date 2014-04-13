From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix dlopen'ing libGL*
Date: Sun, 13 Apr 2014 19:57:57 +0000
Message-ID: <2242.patch.7bbbb9c123a6@nixpkgs.nixlore.dev>
In-Reply-To: <2242@nixpkgs.nixlore.dev>
References: <2242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2242/commits/7bbbb9c123a6824a3a8a714ab4312a6cc2e2d5ab
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libGL* libraries with full soname were missing from the drivers output,
which is what gets linked in /run/opengl-driver. This broke SDL, for example.
---
 pkgs/development/libraries/mesa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index b7de29109dcb..f1106f06ce0f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation {
   '' + /* add libGL* links from /run/opengl-driver */ ''
     (
       cd "$drivers/lib"
-      cp -s "$out"/lib/*.so .
+      cp -s "$out"/lib/*.so* .
     )
   '';
   #ToDo: @vcunat isn't sure if drirc will be found when in $out/etc/, but it doesn't seem important ATM
