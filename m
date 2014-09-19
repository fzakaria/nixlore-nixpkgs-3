From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Refactored to use callPackage right
Date: Fri, 19 Sep 2014 20:14:05 +0000
Message-ID: <4173.patch.ab98629fc937@nixpkgs.nixlore.dev>
In-Reply-To: <4173@nixpkgs.nixlore.dev>
References: <4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4173/commits/ab98629fc93712c2f0d2d1dc3bc8c0a30ec2fbf3
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 pkgs/top-level/lua-packages.nix | 5 +----
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f51030b20a44..57decd1f300e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3729,9 +3729,9 @@ let
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix pkgs lua5_1);
+  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_1; });
 
-  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix pkgs lua5_2);
+  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_2; });
 
   luaPackages = lua52Packages;
 
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 83db0bfb5aeb..88216413576a 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -5,13 +5,10 @@
    for each package in a separate file: the call to the function would
    be almost as must code as the function itself. */
 
-pkgs:
-lua:
+{fetchurl, stdenv, lua}:
 
 let self = _self; _self = with self; {
 
-  inherit (pkgs) fetchurl stdenv;
-
   inherit (stdenv.lib) maintainers;
 
   #define build lua package function
