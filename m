From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] luaPackages.luasocket: compile with unix support
Date: Mon, 30 Oct 2017 22:01:26 +0000
Message-ID: <31006.patch.7d0b91036189@nixpkgs.nixlore.dev>
In-Reply-To: <31006@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006/commits/7d0b910361899ef9fdfa6b2e9e2c7b078da019c3
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 1f70e99c0108..9b1ec10855df 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -388,6 +388,8 @@ let
       );
     '';
 
+    installTargets = [ "install" "install-unix" ];
+
     meta = with stdenv.lib; {
       description = "Network support for Lua";
       homepage = "http://w3.impa.br/~diego/software/luasocket/";
