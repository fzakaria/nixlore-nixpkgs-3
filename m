From: "Daniel Austin" <dan@fluffynukeit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added snap-web-routes to haskellPackages.
Date: Thu, 19 Jun 2014 06:15:55 +0000
Message-ID: <3009.patch.9c5f5afeb0ee@nixpkgs.nixlore.dev>
In-Reply-To: <3009@nixpkgs.nixlore.dev>
References: <3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3009/commits/9c5f5afeb0eefee88d6b15c466451428de014604
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/snap-web-routes/default.nix | 15 +++++++++++++++
 pkgs/top-level/haskell-packages.nix               |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/snap-web-routes/default.nix

diff --git a/pkgs/development/libraries/haskell/snap-web-routes/default.nix b/pkgs/development/libraries/haskell/snap-web-routes/default.nix
new file mode 100644
index 000000000000..d602181b9272
--- /dev/null
+++ b/pkgs/development/libraries/haskell/snap-web-routes/default.nix
@@ -0,0 +1,15 @@
+{ cabal, heist, mtl, snap, snapCore, text, webRoutes, xmlhtml }:
+
+cabal.mkDerivation (self: {
+  pname = "snap-web-routes";
+  version = "0.5.0.0";
+  sha256 = "1ml0b759k2n9bd2x4akz4dfyk8ywnpgrdlcymng4vhjxbzngnniv";
+  buildDepends = [ heist mtl snap snapCore text webRoutes xmlhtml ];
+  meta = {
+    homepage = "https://github.com/lukerandall/snap-web-routes";
+    description = "Type safe URLs for Snap";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
+
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f2334b9e6a8a..96cf3cd92cf2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1990,6 +1990,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   snapBlaze = callPackage ../development/libraries/haskell/snap-blaze/default.nix {};
 
+  snapWebRoutes = callPackage ../development/libraries/haskell/snap-web-routes/default.nix {};
+
   snapCore = callPackage ../development/libraries/haskell/snap/core.nix {};
 
   snapCORS = callPackage ../development/libraries/haskell/snap-cors {};
