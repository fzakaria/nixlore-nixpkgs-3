From: "Dmitry Malikov" <color404051h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.urlencoded: initial
Date: Sat, 01 Sep 2012 23:54:32 +0000
Message-ID: <119.patch.38a844e0e9ae@nixpkgs.nixlore.dev>
In-Reply-To: <119@nixpkgs.nixlore.dev>
References: <119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119/commits/38a844e0e9ae256c41185e818b1af38ea7cc3840
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/urlencoded/default.nix     | 16 ++++++++++++++++
 pkgs/top-level/haskell-packages.nix              |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/urlencoded/default.nix

diff --git a/pkgs/development/libraries/haskell/urlencoded/default.nix b/pkgs/development/libraries/haskell/urlencoded/default.nix
new file mode 100644
index 000000000000..f0a786e55f09
--- /dev/null
+++ b/pkgs/development/libraries/haskell/urlencoded/default.nix
@@ -0,0 +1,16 @@
+{ cabal, mtl, network, split }:
+
+cabal.mkDerivation (self: {
+  pname = "urlencoded";
+  version = "0.3.0.1";
+  sha256 = "1i6r05d5libcilngsa6illcazfv6g4rhibzgk8c2jsjq9cg53ihz";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ mtl network split ];
+  meta = {
+    homepage = "https://github.com/pheaver/urlencoded";
+    description = "Generate or process x-www-urlencoded data";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6df630f62d5f..10d925aea42a 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1524,6 +1524,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   url = callPackage ../development/libraries/haskell/url {};
 
+  urlencoded = callPackage ../development/libraries/haskell/urlencoded { split = self.split_0_1_4_3; };
+
   utf8Light = callPackage ../development/libraries/haskell/utf8-light {};
 
   utf8String = callPackage ../development/libraries/haskell/utf8-string {};
