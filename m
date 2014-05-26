From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Elm: fix evaluation
Date: Mon, 26 May 2014 01:21:02 +0000
Message-ID: <2750.patch.c7452fbf874f@nixpkgs.nixlore.dev>
In-Reply-To: <2750@nixpkgs.nixlore.dev>
References: <2750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2750/commits/c7452fbf874f86d1acfdbe204f8940a2430cc013
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #2749.
---
 pkgs/development/compilers/elm/elm.nix |  7 +++++++
 pkgs/top-level/haskell-packages.nix    | 10 +++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/elm.nix b/pkgs/development/compilers/elm/elm.nix
index 3daa1b507b76..9e3973b7f973 100644
--- a/pkgs/development/compilers/elm/elm.nix
+++ b/pkgs/development/compilers/elm/elm.nix
@@ -24,6 +24,13 @@ cabal.mkDerivation (self: {
     unorderedContainers yaml
   ];
   doCheck = false;
+
+  # https://github.com/NixOS/nixpkgs/issues/2089
+  preConfigure = ''
+    rm -f Setup.hs
+    echo -e "import Distribution.Simple\nmain=defaultMain\n" > Setup.hs
+  '';
+
   meta = {
     homepage = "http://elm-lang.org";
     description = "The Elm language module";
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 216037e74cdf..8cf84fd5e3a2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -664,7 +664,15 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   elerea = callPackage ../development/libraries/haskell/elerea {};
 
-  Elm = callPackage ../development/compilers/elm/elm.nix {};
+  Elm = callPackage ../development/compilers/elm/elm.nix {
+    binary = self.binary_0_7_2_1;
+    pandoc = self.pandoc.override {
+      binary = self.binary_0_7_2_1;
+      zipArchive = self.zipArchive.override {
+        binary = self.binary_0_7_2_1;
+      };
+    };
+  };
 
   elmServer = callPackage ../development/compilers/elm/elm-server.nix {};
 
