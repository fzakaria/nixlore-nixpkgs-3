From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskell-sophia: new expression
Date: Mon, 14 Jul 2014 10:51:33 +0000
Message-ID: <3270.patch.3c919faa3390@nixpkgs.nixlore.dev>
In-Reply-To: <3270@nixpkgs.nixlore.dev>
References: <3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3270/commits/3c919faa33909c1de1605505575f197bc5f44864
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/sophia/default.nix       | 18 ++++++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/sophia/default.nix

diff --git a/pkgs/development/libraries/haskell/sophia/default.nix b/pkgs/development/libraries/haskell/sophia/default.nix
new file mode 100644
index 000000000000..e5bc78cb1377
--- /dev/null
+++ b/pkgs/development/libraries/haskell/sophia/default.nix
@@ -0,0 +1,18 @@
+{ cabal, bindingsSophia, tasty, tastyHunit, cabalBounds }:
+
+cabal.mkDerivation (self: {
+  pname = "sophia";
+  version = "0.1.2";
+  sha256 = "18svfy0ald8cz03vfv3m43w777rxksmaz0713a1vzcmyfb6h5iwg";
+  buildDepends = [ bindingsSophia ];
+  testDepends = [ bindingsSophia tasty tastyHunit ];
+  preConfigure = ''
+    # jailbreak=true produces an syntax error in the cabal file
+    ${cabalBounds}/bin/cabal-bounds drop sophia.cabal
+  '';
+  meta = {
+    description = "Bindings to Sophia library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 235ce8ac6110..a30d824083c6 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2069,6 +2069,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   socks = callPackage ../development/libraries/haskell/socks {};
 
+  sophia = callPackage ../development/libraries/haskell/sophia {};
+
   sparse = callPackage ../development/libraries/haskell/sparse {};
 
   spawn = callPackage ../development/libraries/haskell/spawn {};
