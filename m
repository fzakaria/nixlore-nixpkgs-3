From: "Gergely Risko" <gergely@risko.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add lens-datetime haskell library
Date: Sun, 25 Aug 2013 19:43:24 +0000
Message-ID: <863.patch.9d530a48fa0a@nixpkgs.nixlore.dev>
In-Reply-To: <863@nixpkgs.nixlore.dev>
References: <863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/863/commits/9d530a48fa0a8c726d0b37b667c059166cf05ddf
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/lens-datetime/default.nix    | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/lens-datetime/default.nix

diff --git a/pkgs/development/libraries/haskell/lens-datetime/default.nix b/pkgs/development/libraries/haskell/lens-datetime/default.nix
new file mode 100644
index 000000000000..b1a472dfc7c1
--- /dev/null
+++ b/pkgs/development/libraries/haskell/lens-datetime/default.nix
@@ -0,0 +1,14 @@
+{ cabal, lens, time }:
+
+cabal.mkDerivation (self: {
+  pname = "lens-datetime";
+  version = "0.1.1";
+  sha256 = "0p93211ibq1rkh4aj69xdwan0338k35vb5qyf7zp761nghnk3d47";
+  buildDepends = [ lens time ];
+  meta = {
+    homepage = "http://github.com/klao/lens-datetime";
+    description = "Lenses for Data.Time.* types";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index bb946f2a8b17..7713c63c8184 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1338,6 +1338,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   lens = callPackage ../development/libraries/haskell/lens {};
 
+  lensDatetime = callPackage ../development/libraries/haskell/lens-datetime {};
+
   lenses = callPackage ../development/libraries/haskell/lenses {};
 
   libffi = callPackage ../development/libraries/haskell/libffi {
