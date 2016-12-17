From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks: enable Darwin
Date: Sat, 17 Dec 2016 20:17:49 +0000
Message-ID: <21245.patch.a7347d9e9cac@nixpkgs.nixlore.dev>
In-Reply-To: <21245@nixpkgs.nixlore.dev>
References: <21245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21245/commits/a7347d9e9cacb5afc4feab630e199c61ce9d7c36
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index e1741118fb0f..4da105f93035 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation {
     description = ''A package manager for Lua'';
     license = stdenv.lib.licenses.mit ;
     maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
 }
