From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.esqueleto: New expression
Date: Sun, 15 Sep 2013 16:25:11 +0000
Message-ID: <971.patch.6dfd36781f9d@nixpkgs.nixlore.dev>
In-Reply-To: <971@nixpkgs.nixlore.dev>
References: <971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/971/commits/6dfd36781f9df3af1374539b426273ab36e09cd9
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/esqueleto/default.nix   | 25 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/esqueleto/default.nix

diff --git a/pkgs/development/libraries/haskell/esqueleto/default.nix b/pkgs/development/libraries/haskell/esqueleto/default.nix
new file mode 100644
index 000000000000..4e0abd3c34f6
--- /dev/null
+++ b/pkgs/development/libraries/haskell/esqueleto/default.nix
@@ -0,0 +1,25 @@
+{ cabal, conduit, hspec, HUnit, monadControl, monadLogger
+, persistent, persistentSqlite, persistentTemplate, QuickCheck
+, resourcet, tagged, text, transformers, unorderedContainers
+}:
+
+cabal.mkDerivation (self: {
+  pname = "esqueleto";
+  version = "1.3.4.2";
+  sha256 = "1gp0jy8ra11ansari659wqvwafw1pi2svl3w16wa5dv9xk3v9pr6";
+  buildDepends = [
+    conduit monadLogger persistent resourcet tagged text transformers
+    unorderedContainers
+  ];
+  testDepends = [
+    conduit hspec HUnit monadControl monadLogger persistent
+    persistentSqlite persistentTemplate QuickCheck text transformers
+  ];
+  meta = {
+    homepage = "https://github.com/meteficha/esqueleto";
+    description = "Bare bones, type-safe EDSL for SQL queries on persistent backends";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.ocharles ];
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 8947945abb4c..0dec37d1fcc8 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -934,6 +934,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   either = callPackage ../development/libraries/haskell/either {};
 
+  esqueleto = callPackage ../development/libraries/haskell/esqueleto {};
+
   exceptionMtl = callPackage ../development/libraries/haskell/exception-mtl {};
 
   exceptionTransformers = callPackage ../development/libraries/haskell/exception-transformers {};
