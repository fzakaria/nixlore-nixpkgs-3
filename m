From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] torch: remove broken luajitPackages
Date: Mon, 14 Mar 2016 10:15:56 +0000
Message-ID: <13913.patch.ebd7598da486@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913/commits/ebd7598da486772c2634bd71735c6d7ddad2c600
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d7f69699292..710118172aab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5159,7 +5159,6 @@ let
 
   lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_1; });
   lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_2; });
-  luajitPackages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = luajit; });
 
   luaPackages = lua52Packages;
 
