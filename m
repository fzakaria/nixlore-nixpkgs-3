From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.luaexpat: Removing broken meta attribute.
Date: Sun, 26 Apr 2020 18:29:08 +0000
Message-ID: <86071.patch.5a31e46b7aea@nixpkgs.nixlore.dev>
In-Reply-To: <86071@nixpkgs.nixlore.dev>
References: <86071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86071/commits/5a31e46b7aeabfcc25acc0b5d44046fd2981a4e9
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like luaexpat as been mistakenly marked as broken during a
20.03 a zero hydra failures tree-wide commit. Removing the broken meta
attribute.

Discovered this problem when trying to rebuild the prosody XMPP server.
---
 pkgs/development/lua-modules/generated-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 07115f9f72c4..c4173cdf9c24 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -990,7 +990,6 @@ luaexpat = buildLuarocksPackage {
     license = {
       fullName = "MIT/X11";
     };
-    broken = true;
   };
 };
 luaffi = buildLuarocksPackage {
@@ -1559,4 +1558,3 @@ vstruct = buildLuarocksPackage {
 
 }
 /* GENERATED */
-
