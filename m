From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] haskell-cmdargs: Split off version 0.9.7.
Date: Sun, 09 Sep 2012 05:27:37 +0000
Message-ID: <126.patch.dfea5f299b65@nixpkgs.nixlore.dev>
In-Reply-To: <126@nixpkgs.nixlore.dev>
References: <126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126/commits/dfea5f299b6583dbc76e4e7834a27e4f0cbc961d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are packages which still depend on version < 0.10,
so we provide 0.9.7 here.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/haskell/cmdargs/0.10.nix          | 17 +++++++++++++++++
 .../libraries/haskell/cmdargs/0.9.7.nix         | 16 ++++++++++++++++
 .../libraries/haskell/cmdargs/default.nix       | 17 -----------------
 pkgs/top-level/haskell-packages.nix             |  4 +++-
 4 files changed, 36 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/cmdargs/0.10.nix
 create mode 100644 pkgs/development/libraries/haskell/cmdargs/0.9.7.nix
 delete mode 100644 pkgs/development/libraries/haskell/cmdargs/default.nix

diff --git a/pkgs/development/libraries/haskell/cmdargs/0.10.nix b/pkgs/development/libraries/haskell/cmdargs/0.10.nix
new file mode 100644
index 000000000000..0719bf5a03cc
--- /dev/null
+++ b/pkgs/development/libraries/haskell/cmdargs/0.10.nix
@@ -0,0 +1,17 @@
+{ cabal, filepath, transformers }:
+
+cabal.mkDerivation (self: {
+  pname = "cmdargs";
+  version = "0.10";
+  sha256 = "1xx4cks3hr2ldb0hd5hnc53dpns2zm4gc1dw25gs1vc977kga3hz";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ filepath transformers ];
+  meta = {
+    homepage = "http://community.haskell.org/~ndm/cmdargs/";
+    description = "Command line argument processing";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/libraries/haskell/cmdargs/0.9.7.nix b/pkgs/development/libraries/haskell/cmdargs/0.9.7.nix
new file mode 100644
index 000000000000..02d2ad7521a7
--- /dev/null
+++ b/pkgs/development/libraries/haskell/cmdargs/0.9.7.nix
@@ -0,0 +1,16 @@
+{ cabal, filepath, transformers }:
+
+cabal.mkDerivation (self: {
+  pname = "cmdargs";
+  version = "0.9.7";
+  sha256 = "0w3y94hjq5w1i2vcj45jfdbi1iadib2nsv0pa3w9dmqvn9wxlvz4";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ filepath transformers ];
+  meta = {
+    homepage = "http://community.haskell.org/~ndm/cmdargs/";
+    description = "Command line argument processing";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/cmdargs/default.nix b/pkgs/development/libraries/haskell/cmdargs/default.nix
deleted file mode 100644
index 0719bf5a03cc..000000000000
--- a/pkgs/development/libraries/haskell/cmdargs/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ cabal, filepath, transformers }:
-
-cabal.mkDerivation (self: {
-  pname = "cmdargs";
-  version = "0.10";
-  sha256 = "1xx4cks3hr2ldb0hd5hnc53dpns2zm4gc1dw25gs1vc977kga3hz";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ filepath transformers ];
-  meta = {
-    homepage = "http://community.haskell.org/~ndm/cmdargs/";
-    description = "Command line argument processing";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b45db385e59c..5ebd2e9f697e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -527,7 +527,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   clientsession = callPackage ../development/libraries/haskell/clientsession {};
 
-  cmdargs = callPackage ../development/libraries/haskell/cmdargs {};
+  cmdargs_0_9_7 = callPackage ../development/libraries/haskell/cmdargs/0.9.7.nix {};
+  cmdargs_0_10 = callPackage ../development/libraries/haskell/cmdargs/0.10.nix {};
+  cmdargs = self.cmdargs_0_10;
 
   cmdlib = callPackage ../development/libraries/haskell/cmdlib {};
 
