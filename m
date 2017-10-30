From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] luaPackages.luaexpat: don't set isLibrary
Date: Mon, 30 Oct 2017 22:01:20 +0000
Message-ID: <31006.patch.309c74fd848e@nixpkgs.nixlore.dev>
In-Reply-To: <31006@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006/commits/309c74fd848e0283e33ebbe04fa0d5005b8f0e20
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag seems to be useless.
---
 pkgs/top-level/lua-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 6327995833c4..72e64debe2b8 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -141,7 +141,6 @@ let
   luaexpat = buildLuaPackage rec {
     version = "1.3.0";
     name = "expat-${version}";
-    isLibrary = true;
 
     src = fetchurl {
       url = "https://matthewwild.co.uk/projects/luaexpat/luaexpat-${version}.tar.gz";
