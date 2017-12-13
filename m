From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] haskell: add tests covering ghcWith{Packages,Hoogle}
Date: Wed, 13 Dec 2017 10:19:50 +0000
Message-ID: <32629.patch.23485c696632@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/23485c696632d40049118ae626c74f5f780c6959
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix      |  2 +
 pkgs/development/haskell-modules/tests.nix    | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/tests.nix

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 53d1b758736a..4b6755273edd 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -272,4 +272,6 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
       withHoogle = self.ghcWithHoogle;
     };
 
+    tests = callPackage ./tests.nix {};
+
   }
diff --git a/pkgs/development/haskell-modules/tests.nix b/pkgs/development/haskell-modules/tests.nix
new file mode 100644
index 000000000000..bc4c3de50295
--- /dev/null
+++ b/pkgs/development/haskell-modules/tests.nix
@@ -0,0 +1,37 @@
+{ ghcWithPackages
+, ghcWithHoogle
+, stdenv
+, ghc
+, pkgs
+}:
+
+let
+  ghcWithPackagesTest = ghcWithPackages (ps: [ps.conduit]);
+  ghcWithHoogleTest = ghcWithHoogle (ps: [ps.conduit]);
+  ghcWithConduit = pkgs.writeText "ghc-with-conduit.hs" ''
+    import Data.Conduit
+    import Control.Monad.RWS
+
+    main = undefined
+  '';
+in stdenv.mkDerivation {
+  name = "tests-for-${ghc.name}";
+
+  buildCommand = ''
+    echo "running tests..."
+
+    echo "assert Data.Conduit page is generated"
+    test -e ${ghcWithHoogleTest}/share/doc/html/Data-Conduit.html
+  
+    echo "assert conduit dependency mtl is generated"
+    test -e ${ghcWithHoogleTest}/share/doc/html/Control-Monad-RWS.html
+
+    ${ghcWithPackagesTest}/bin/ghc -o Foo ${ghcWithConduit}
+
+    echo "done!"
+    mkdir $out
+    touch $out/success
+  '';
+ 
+  meta.platforms = stdenv.lib.platforms.all;
+}
