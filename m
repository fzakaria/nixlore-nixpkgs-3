From: "Tom Dimiduk" <tom@dimiduk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add directory haskell package
Date: Sat, 21 Jun 2014 12:49:28 +0000
Message-ID: <3034.patch.b2724b824887@nixpkgs.nixlore.dev>
In-Reply-To: <3034@nixpkgs.nixlore.dev>
References: <3034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3034/commits/b2724b824887ab1d027a7a935c0764789423f514
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/directory/default.nix         | 13 +++++++++++++
 pkgs/top-level/haskell-packages.nix                 |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/directory/default.nix

diff --git a/pkgs/development/libraries/haskell/directory/default.nix b/pkgs/development/libraries/haskell/directory/default.nix
new file mode 100644
index 000000000000..d1ba858b44ef
--- /dev/null
+++ b/pkgs/development/libraries/haskell/directory/default.nix
@@ -0,0 +1,13 @@
+{ cabal, filepath, time }:
+
+cabal.mkDerivation (self: {
+  pname = "directory";
+  version = "1.2.1.0";
+  sha256 = "110ch0nd2hh5fsq3whrvj85s0h27ch1q6xg7z9s6mqbd6k6p9yzs";
+  buildDepends = [ filepath time ];
+  meta = {
+    description = "library for directory handling";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 4441a85b1998..ffc87e9e8334 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -635,6 +635,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   directoryTree = callPackage ../development/libraries/haskell/directory-tree {};
 
+  directory = callPackage ../development/libraries/haskell/directory {};
+
   distributedStatic = callPackage ../development/libraries/haskell/distributed-static {};
 
   distributive = callPackage ../development/libraries/haskell/distributive {};
