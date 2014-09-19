From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Switched from import to callPackage
Date: Fri, 19 Sep 2014 20:14:04 +0000
Message-ID: <4173.patch.5fe55e19d28d@nixpkgs.nixlore.dev>
In-Reply-To: <4173@nixpkgs.nixlore.dev>
References: <4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4173/commits/5fe55e19d28df1f0689d6588a8722d31074ba27d
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48761b93700f..f51030b20a44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3729,9 +3729,9 @@ let
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (import ./lua-packages.nix pkgs lua5_1);
+  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix pkgs lua5_1);
 
-  lua52Packages = recurseIntoAttrs (import ./lua-packages.nix pkgs lua5_2);
+  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix pkgs lua5_2);
 
   luaPackages = lua52Packages;
 
