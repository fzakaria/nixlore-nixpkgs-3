From: "Chris Heller" <cheller@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove version. Make default
Date: Wed, 02 Jul 2014 04:15:17 +0000
Message-ID: <3157.patch.1ca3e9c68184@nixpkgs.nixlore.dev>
In-Reply-To: <3157@nixpkgs.nixlore.dev>
References: <3157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3157/commits/1ca3e9c68184e51570478721d7914dc00f49e75b
X-GitHub-Login: hellertime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/Thrift/0.6.0.1.nix           | 14 --------------
 .../libraries/haskell/Thrift/default.nix           | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  3 +--
 3 files changed, 15 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/Thrift/0.6.0.1.nix
 create mode 100644 pkgs/development/libraries/haskell/Thrift/default.nix

diff --git a/pkgs/development/libraries/haskell/Thrift/0.6.0.1.nix b/pkgs/development/libraries/haskell/Thrift/0.6.0.1.nix
deleted file mode 100644
index c1e6ef6df2d4..000000000000
--- a/pkgs/development/libraries/haskell/Thrift/0.6.0.1.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ cabal, binary, HTTP, network }:
-
-cabal.mkDerivation (self: {
-  pname = "Thrift";
-  version = "0.6.0.1";
-  sha256 = "0yk496zql0jpyj83ybdzffc03sylf5pwn093k831m99j54l2r5yv";
-  buildDepends = [ binary HTTP network ];
-  meta = {
-    homepage = "http://thrift.apache.org";
-    description = "Haskell bindings for the Apache Thrift RPC system";
-    license = "unknown";
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/Thrift/default.nix b/pkgs/development/libraries/haskell/Thrift/default.nix
new file mode 100644
index 000000000000..c1e6ef6df2d4
--- /dev/null
+++ b/pkgs/development/libraries/haskell/Thrift/default.nix
@@ -0,0 +1,14 @@
+{ cabal, binary, HTTP, network }:
+
+cabal.mkDerivation (self: {
+  pname = "Thrift";
+  version = "0.6.0.1";
+  sha256 = "0yk496zql0jpyj83ybdzffc03sylf5pwn093k831m99j54l2r5yv";
+  buildDepends = [ binary HTTP network ];
+  meta = {
+    homepage = "http://thrift.apache.org";
+    description = "Haskell bindings for the Apache Thrift RPC system";
+    license = "unknown";
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 0b00ecf4fbd8..6510ef6f7cd0 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2284,8 +2284,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   threads = callPackage ../development/libraries/haskell/threads {};
 
-  Thrift_0_6_0_1 = callPackage ../development/libraries/haskell/Thrift/0.6.0.1.nix {};
-  Thrift = self.Thrift_0_6_0_1;
+  Thrift = callPackage ../development/libraries/haskell/Thrift {};
 
   thyme = callPackage ../development/libraries/haskell/thyme {};
 
