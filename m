From: "Dmitry Malikov" <color404051h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.liblastfm: initial
Date: Sat, 01 Sep 2012 23:54:33 +0000
Message-ID: <119.patch.d4145f4f7dcb@nixpkgs.nixlore.dev>
In-Reply-To: <119@nixpkgs.nixlore.dev>
References: <119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119/commits/d4145f4f7dcbda697cb4cad37f46ab194c2f2d29
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/liblastfm/default.nix       | 15 +++++++++++++++
 pkgs/top-level/haskell-packages.nix               |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/liblastfm/default.nix

diff --git a/pkgs/development/libraries/haskell/liblastfm/default.nix b/pkgs/development/libraries/haskell/liblastfm/default.nix
new file mode 100644
index 000000000000..c625fc444796
--- /dev/null
+++ b/pkgs/development/libraries/haskell/liblastfm/default.nix
@@ -0,0 +1,15 @@
+{ cabal, aeson, curl, mtl, pureMD5, urlencoded, utf8String, xml }:
+
+cabal.mkDerivation (self: {
+  pname = "liblastfm";
+  version = "0.0.3.4";
+  sha256 = "1d8fypl9s64jpsr8hygyfqq6jzv1bvd22zq4f93xsffpvv7nqnyk";
+  buildDepends = [
+    aeson curl mtl pureMD5 urlencoded utf8String xml
+  ];
+  meta = {
+    description = "Wrapper to Lastfm API";
+    license = self.stdenv.lib.licenses.mit;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 10d925aea42a..61f1a86deec5 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1016,6 +1016,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   libmpd = callPackage ../development/libraries/haskell/libmpd {};
 
+  liblastfm = callPackage ../development/libraries/haskell/liblastfm {};
+
   liftedBase = callPackage ../development/libraries/haskell/lifted-base {};
 
   ListLike = callPackage ../development/libraries/haskell/ListLike {};
