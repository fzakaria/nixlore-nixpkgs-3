From: =?utf-8?q?Roman_Pla=CC=81s=CC=8Cil?= <me@rplasil.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luajit: add version with gc64 enabled
Date: Thu, 16 Jan 2020 03:15:40 +0000
Message-ID: <77800.patch.2afe8925ae0a@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800/commits/2afe8925ae0ad4027d4609b36750f6f320258bf4
X-GitHub-Login: Quiark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/default.nix   | 4 ++++
 pkgs/development/interpreters/luajit/2.1-gc64.nix | 9 +++++++++
 pkgs/development/interpreters/luajit/default.nix  | 2 ++
 pkgs/top-level/all-packages.nix                   | 2 +-
 4 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/luajit/2.1-gc64.nix

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 7e79ff8f117a..93b6ab2dceff 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -65,4 +65,8 @@ in rec {
     inherit callPackage;
   };
 
+  luajit_2_1_gc64 = import ../luajit/2.1-gc64.nix {
+    self = luajit_2_1_gc64;
+    inherit callPackage;
+  };
 }
diff --git a/pkgs/development/interpreters/luajit/2.1-gc64.nix b/pkgs/development/interpreters/luajit/2.1-gc64.nix
new file mode 100644
index 000000000000..9b529e4495a0
--- /dev/null
+++ b/pkgs/development/interpreters/luajit/2.1-gc64.nix
@@ -0,0 +1,9 @@
+{ self, callPackage }:
+callPackage ./default.nix {
+  inherit self;
+  version = "2.1.0-beta3";
+  name = "2.1.0-beta3-gc64";
+  isStable = false;
+  sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
+  withGC64 = true;
+}
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 5b7761164472..8f743a00e66f 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -5,6 +5,7 @@
 , version
 , extraMeta ? {}
 , callPackage
+, withGC64 ? false
 , self
 , packageOverrides ? (self: super: {})
 }:
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     "CROSS=${stdenv.cc.targetPrefix}"
     # TODO: when pointer size differs, we would need e.g. -m32
     "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"
+    (stdenv.lib.optionalString withGC64 "XCFLAGS=-DLUAJIT_ENABLE_GC64")
   ];
   buildFlags = [ "amalg" ]; # Build highly optimized version
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ced358bb501a..4e33d6d328f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9097,7 +9097,7 @@ in
 
   ### LUA interpreters
   luaInterpreters = callPackage ./../development/interpreters/lua-5 {};
-  inherit (luaInterpreters) lua5_1 lua5_2 lua5_2_compat lua5_3 lua5_3_compat luajit_2_1 luajit_2_0;
+  inherit (luaInterpreters) lua5_1 lua5_2 lua5_2_compat lua5_3 lua5_3_compat luajit_2_1 luajit_2_0 luajit_2_1_gc64;
 
   lua5 = lua5_2_compat;
   lua = lua5;
