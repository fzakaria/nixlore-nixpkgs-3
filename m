From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] Minifix: didn't use the name variable in the package.
Date: Wed, 20 Nov 2013 15:47:04 +0000
Message-ID: <1250.patch.49bf24649144@nixpkgs.nixlore.dev>
In-Reply-To: <1250@nixpkgs.nixlore.dev>
References: <1250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1250/commits/49bf24649144edd7c356c0c79ee38cf54fba791c
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index f4a8e3169275..e5e3aed8d124 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec{
     name = "LuaJIT-${version}";
 
     src = fetchurl {
-        url="http://luajit.org/download/LuaJIT-2.0.2.tar.gz";
+        url="http://luajit.org/download/${name}.tar.gz";
         sha256="0f3cykihfdn3gi6na9p0xjd4jnv26z18m441n5vyg42q9abh4ln0";
     };
 
