From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luaexpat: unbreak, it builds just fine
Date: Wed, 22 Apr 2020 21:21:27 +0000
Message-ID: <85814.patch.a01979ad4b8e@nixpkgs.nixlore.dev>
In-Reply-To: <85814@nixpkgs.nixlore.dev>
References: <85814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85814/commits/a01979ad4b8e880e25d86d51fb8f44a1243b7bbe
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While upgrading my Jabber server to 20.03 I noticed that the package was
marked broken but builds just fine.
---
 pkgs/development/lua-modules/generated-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 07115f9f72c4..d95ce128b737 100644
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
