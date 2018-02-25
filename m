From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] luaPackages.bit32: remove unnecessary include
Date: Sun, 25 Feb 2018 21:40:27 +0000
Message-ID: <35581.patch.e17928502168@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581/commits/e179285021687ad39192278771a1876b61f8fcb3
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 626873e8bfce..74d7e9925bfb 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -55,7 +55,7 @@ let
     };
 
     buildPhase = ''
-      cc -shared -I${lua}/include -Ic-api lbitlib.c -o bit32.so
+      cc -shared -Ic-api lbitlib.c -o bit32.so
     '';
 
     installPhase = ''
