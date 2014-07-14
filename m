From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskell-bindings-sophia: new expression
Date: Mon, 14 Jul 2014 10:51:32 +0000
Message-ID: <3270.patch.fba618604818@nixpkgs.nixlore.dev>
In-Reply-To: <3270@nixpkgs.nixlore.dev>
References: <3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3270/commits/fba618604818cebcd1080adef294875254b3b00f
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/bindings-sophia/default.nix   | 13 +++++++++++++
 pkgs/top-level/haskell-packages.nix                 |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/bindings-sophia/default.nix

diff --git a/pkgs/development/libraries/haskell/bindings-sophia/default.nix b/pkgs/development/libraries/haskell/bindings-sophia/default.nix
new file mode 100644
index 000000000000..dd6aaca953e1
--- /dev/null
+++ b/pkgs/development/libraries/haskell/bindings-sophia/default.nix
@@ -0,0 +1,13 @@
+{ cabal, bindingsDSL }:
+
+cabal.mkDerivation (self: {
+  pname = "bindings-sophia";
+  version = "0.2.0.2";
+  sha256 = "0fiibm7nrsx9pzi2lvhhbw71bah6s22h3jvn417ng3lj6ghhzii6";
+  buildDepends = [ bindingsDSL ];
+  meta = {
+    description = "Low-level bindings to sophia library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 0ae4459c1129..235ce8ac6110 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -248,6 +248,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   bindingsPosix = callPackage ../development/libraries/haskell/bindings-posix {};
 
+  bindingsSophia = callPackage ../development/libraries/haskell/bindings-sophia {};
+
   bitarray = callPackage ../development/libraries/haskell/bitarray {};
 
   bitmap = callPackage ../development/libraries/haskell/bitmap {};
