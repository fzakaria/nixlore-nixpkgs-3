From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] some more cleanup
Date: Mon, 15 Jan 2018 15:53:18 +0000
Message-ID: <33903.patch.f34aadf55147@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/f34aadf551474b207c0f4f982c88aa36cfd51ef1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.3.nix      | 2 +-
 pkgs/development/interpreters/luajit/default.nix | 4 +---
 pkgs/top-level/all-packages.nix                  | 3 ---
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index 84d84cd08086..3925979e4cd7 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, readline, compat ? false
-, lua-setup-hook, callPackage
+, callPackage
 , self
 , packageOverrides ? (self: super: {})
 }:
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 1e7ee45af7fc..9142de3ad067 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -57,9 +57,7 @@ stdenv.mkDerivation rec {
     ];
     setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
-    passthru = let
-      luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
-    in rec {
+    passthru = rec {
       buildEnv = callPackage ../lua-5/wrapper.nix { lua = self;
       inherit (luaPackages) requiredLuaModules;
       };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a58bc5f76cd9..d66115b8dbda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7859,9 +7859,6 @@ in
 
   luajit_2_1 = callPackage ../development/interpreters/luajit/2.1.nix {
     self = luajit_2_1;
-    version = "2.1.0-beta3";
-    isStable = false;
-    sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
   };
 
   luajit = luajit_2_1;
