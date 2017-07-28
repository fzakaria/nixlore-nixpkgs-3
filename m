From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] luaPackages.luaexpat: don't set isLibrary
Date: Fri, 28 Jul 2017 12:59:38 +0000
Message-ID: <27716.patch.8a95b75910ef@nixpkgs.nixlore.dev>
In-Reply-To: <27716@nixpkgs.nixlore.dev>
References: <27716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27716/commits/8a95b75910ef6af4d2e1cb2aee217214317cb7da
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag seems to be useless.
---
 pkgs/top-level/lua-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 525b65fb3370..29e56ea39f82 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -106,7 +106,6 @@ let
   luaexpat = buildLuaPackage rec {
     version = "1.3.0";
     name = "expat-${version}";
-    isLibrary = true;
     src = fetchurl {
       url = "https://matthewwild.co.uk/projects/luaexpat/luaexpat-${version}.tar.gz";
       sha256 = "1hvxqngn0wf5642i5p3vcyhg3pmp102k63s9ry4jqyyqc1wkjq6h";
