From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Simplified lua-packages function arguments to look nicer in all-packages
Date: Fri, 19 Sep 2014 20:14:03 +0000
Message-ID: <4173.patch.57c4b2edfa34@nixpkgs.nixlore.dev>
In-Reply-To: <4173@nixpkgs.nixlore.dev>
References: <4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4173/commits/57c4b2edfa34d971221f302826dae14feb91ea2b
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 ++----------
 pkgs/top-level/lua-packages.nix |  5 +++--
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f55bcf1d4924..48761b93700f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3729,17 +3729,9 @@ let
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (import ./lua-packages.nix {
-    pkgs = pkgs // {
-      lua = lua5_1;
-    };
-  });
+  lua51Packages = recurseIntoAttrs (import ./lua-packages.nix pkgs lua5_1);
 
-  lua52Packages = recurseIntoAttrs (import ./lua-packages.nix {
-    pkgs = pkgs // {
-      lua = lua5_2;
-    };
-  });
+  lua52Packages = recurseIntoAttrs (import ./lua-packages.nix pkgs lua5_2);
 
   luaPackages = lua52Packages;
 
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index c900044f407a..83db0bfb5aeb 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -5,11 +5,12 @@
    for each package in a separate file: the call to the function would
    be almost as must code as the function itself. */
 
-{pkgs}:
+pkgs:
+lua:
 
 let self = _self; _self = with self; {
 
-  inherit (pkgs) fetchurl stdenv lua;
+  inherit (pkgs) fetchurl stdenv;
 
   inherit (stdenv.lib) maintainers;
 
