From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] ghcjs: Progress on executables: always link ghcjs-prim
Date: Wed, 17 Feb 2016 16:20:02 +0000
Message-ID: <13074.patch.6c2098fa768d@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/6c2098fa768d2b265c7e936c3f2402af2420c883
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix   | 18 ++++++++++--------
 .../haskell-modules/configuration-ghcjs.nix    |  8 ++++++--
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index 5bc733912678..1943066b6bfa 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -15,14 +15,13 @@ let
     owner = "forked-upstream-packages-for-ghcjs";
     repo = "ghcjs";
 
-    #rev = "4ebfa7cae3d96732b55a4bf8c5ab8e3aec148869";
-    #sha256 = "1qrmhz2q81639brks8v17673inxw2xihaz8m4xk9k1y3n6kgw7zh";
+    # dyn keys
+    #rev = "10a9ecaec4cfd180b29c3e443ec04a2694d5643f";
+    #sha256 = "1a3k30yi9r9c4x713b2w4ka13lazz7sx79fhq6k7wmnn8dzf0xg7";
 
-    #rev = "c883be65b0f0441135ea1d244c342c8634b79ed6";
-    #sha256 = "1spbrdhnhlr0l13a3hixbbaxicz96yw655vv6kbfnqqljssilv4z";
-
-    rev = "ec48bbdd600d8f39dc26961b4b18c75d80c05625";
-    sha256 = "0d5s96h0qx08rdg15y9zq61rs4x8s2g3d0x4bpldnabnrvilhywk";
+    # hard keys
+    rev = "91880ffac598320c1b5b20fbde6926a30b3abece";
+    sha256 = "1759hrp4qykns806f73bbj5iz4sy22azw0vq39d2jb14x6vgdba5";
   };
 
   ghcFork = fetchFromGitHub {
@@ -100,7 +99,10 @@ in buildEnv {
     cp ${ghcLibDir}/settings ${ghcjsLibDir}/
     cp ${ghcLibDir}/platformConstants ${ghcjsLibDir}/
 
-    # Install dummy configuration
+    # Install real configuration
+    cp -r ${src}/ghcjs/lib/etc/* ${ghcjsLibDir}/
+
+    # Install headers
     cp -r ${ghcFork}/data/include/ ${ghcjsLibDir}
 
     # Install unlit
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index efa1684abe99..83ffa548395d 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -19,8 +19,12 @@ self: super: {
   inherit (self.ghc.bootPkgs)
     jailbreak-cabal hscolour alex happy genprimopcode gtk2hs-buildtools rehoo hoogle;
 
-  # Disable haddock everywhere
-  mkDerivation = drv: super.mkDerivation ({ doHaddock = false; } // drv);
+  mkDerivation = drv: super.mkDerivation (drv
+    // { doHaddock = false; } # Disable haddock everywhere
+    // pkgs.lib.optionalAttrs (drv.isExecutable or false) {
+      # Linker needs ghcjs-prim
+      executableHaskellDepends = drv.executableHaskellDepends ++ [ self.ghcjs-prim ];
+    });
 
   # Libraries from ghc repo
   rts = null;
