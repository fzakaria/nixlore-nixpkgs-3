From: =?utf-8?q?S=C3=B6nke_Hahn?= <soenkehahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell-io-memoize: new package, v1.0.0.0
Date: Wed, 11 Jun 2014 07:59:25 +0000
Message-ID: <2893.patch.1d3477c422a1@nixpkgs.nixlore.dev>
In-Reply-To: <2893@nixpkgs.nixlore.dev>
References: <2893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2893/commits/1d3477c422a1b756e46683f51a87ec8b58dc6c80
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/io-memoize/default.nix        | 13 +++++++++++++
 pkgs/top-level/haskell-packages.nix                 |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/io-memoize/default.nix

diff --git a/pkgs/development/libraries/haskell/io-memoize/default.nix b/pkgs/development/libraries/haskell/io-memoize/default.nix
new file mode 100644
index 000000000000..bba2cd3b1e0f
--- /dev/null
+++ b/pkgs/development/libraries/haskell/io-memoize/default.nix
@@ -0,0 +1,13 @@
+{ cabal, spawn }:
+
+cabal.mkDerivation (self: {
+  pname = "io-memoize";
+  version = "1.0.0.0";
+  sha256 = "1z6aimyg7wasaqmacpch7skfm9iyl7khd54lfmb8iwghyfvah5d0";
+  buildDepends = [ spawn ];
+  meta = {
+    description = "Memoize IO actions";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 3676d46cff1d..c519eb14080e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1236,6 +1236,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   ioChoice = callPackage ../development/libraries/haskell/io-choice {};
 
+  ioMemoize = callPackage ../development/libraries/haskell/io-memoize {};
+
   IORefCAS = callPackage ../development/libraries/haskell/IORefCAS {};
 
   IOSpec = callPackage ../development/libraries/haskell/IOSpec {};
