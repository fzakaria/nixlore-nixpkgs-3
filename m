From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix several Haskell expressions to work with GHC 7.8.2
Date: Sun, 04 May 2014 04:08:45 +0000
Message-ID: <2490.patch.258b954eaf40@nixpkgs.nixlore.dev>
In-Reply-To: <2490@nixpkgs.nixlore.dev>
References: <2490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2490/commits/258b954eaf40b0183169f398efab486d483708ae
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially important with regard to the new default of
dynamically linked libraries and executables.
---
 .../libraries/haskell/download-curl/default.nix       |  3 +++
 .../development/libraries/haskell/ghc-mod/default.nix |  1 +
 .../tools/haskell/cabal-bounds/default.nix            | 11 +++++++++++
 pkgs/development/tools/haskell/hdevtools/default.nix  | 11 +++++++++++
 4 files changed, 26 insertions(+)

diff --git a/pkgs/development/libraries/haskell/download-curl/default.nix b/pkgs/development/libraries/haskell/download-curl/default.nix
index 935004a6bb0f..772b52ed329e 100644
--- a/pkgs/development/libraries/haskell/download-curl/default.nix
+++ b/pkgs/development/libraries/haskell/download-curl/default.nix
@@ -5,6 +5,9 @@ cabal.mkDerivation (self: {
   version = "0.1.4";
   sha256 = "1wf3pf2k4i6jvpfsjlxdj6v53qd33jj1z1ipaf3p47glgx4xw3lm";
   buildDepends = [ curl feed tagsoup xml ];
+  preConfigure = ''
+    sed -i -e 's/0\.13/0.14/' download-curl.cabal
+  '';
   meta = {
     homepage = "http://code.haskell.org/~dons/code/download-curl";
     description = "High-level file download based on URLs";
diff --git a/pkgs/development/libraries/haskell/ghc-mod/default.nix b/pkgs/development/libraries/haskell/ghc-mod/default.nix
index feaf0c9be6e7..5c8ffb0d1dc0 100644
--- a/pkgs/development/libraries/haskell/ghc-mod/default.nix
+++ b/pkgs/development/libraries/haskell/ghc-mod/default.nix
@@ -31,6 +31,7 @@ cabal.mkDerivation (self: {
     #! ${self.stdenv.shell}
     COMMAND=\$1
     shift
+    export LD_LIBRARY_PATH=$out/lib/ghc-${self.ghc.version}/${self.pname}-${self.version}
     eval exec $out/bin/.ghc-mod-wrapped \$COMMAND \$( ${self.ghc.GHCGetPackages} ${self.ghc.version} | tr " " "\n" | tail -n +2 | paste -d " " - - | sed 's/.*/-g "&"/' | tr "\n" " ") "\$@"
     EOF
     chmod +x $out/bin/ghc-mod
diff --git a/pkgs/development/tools/haskell/cabal-bounds/default.nix b/pkgs/development/tools/haskell/cabal-bounds/default.nix
index aabc9b010f5f..a1d7302bc251 100644
--- a/pkgs/development/tools/haskell/cabal-bounds/default.nix
+++ b/pkgs/development/tools/haskell/cabal-bounds/default.nix
@@ -14,6 +14,17 @@ cabal.mkDerivation (self: {
   testDepends = [ filepath tasty tastyGolden ];
   jailbreak = true;
   doCheck = false;
+  postInstall = ''
+    mv $out/bin/cabal-bounds $out/bin/.cabal-bounds-wrapped
+    cat - > $out/bin/cabal-bounds <<EOF
+    #! ${self.stdenv.shell}
+    COMMAND=\$1
+    shift
+    export LD_LIBRARY_PATH=$out/lib/ghc-${self.ghc.version}/${self.pname}-${self.version}
+    eval exec $out/bin/.cabal-bounds-wrapped "\$@"
+    EOF
+    chmod +x $out/bin/cabal-bounds
+  '';
   meta = {
     description = "A command line program for managing the bounds/versions of the dependencies in a cabal file";
     license = self.stdenv.lib.licenses.bsd3;
diff --git a/pkgs/development/tools/haskell/hdevtools/default.nix b/pkgs/development/tools/haskell/hdevtools/default.nix
index da5eb778803b..8b7e31807480 100644
--- a/pkgs/development/tools/haskell/hdevtools/default.nix
+++ b/pkgs/development/tools/haskell/hdevtools/default.nix
@@ -7,6 +7,17 @@ cabal.mkDerivation (self: {
   isLibrary = false;
   isExecutable = true;
   buildDepends = [ cmdargs ghcPaths network syb time ];
+  postInstall = ''
+    mv $out/bin/hdevtools $out/bin/.hdevtools-wrapped
+    cat - > $out/bin/hdevtools <<EOF
+    #! ${self.stdenv.shell}
+    COMMAND=\$1
+    shift
+    export LD_LIBRARY_PATH=$out/lib/ghc-${self.ghc.version}/${self.pname}-${self.version}
+    eval exec $out/bin/.hdevtools-wrapped \$COMMAND \$( ${self.ghc.GHCGetPackages} ${self.ghc.version} | tr " " "\n" | tail -n +2 | paste -d " " - - | sed 's/.*/-g "&"/' | tr "\n" " ") "\$@"
+    EOF
+    chmod +x $out/bin/hdevtools
+  '';
   meta = {
     homepage = "https://github.com/bitc/hdevtools/";
     description = "Persistent GHC powered background server for FAST haskell development tools";
