From: "Benedict Aas" <x+g@shou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spago: init at 0.8.5.0
Date: Sat, 13 Jul 2019 12:51:46 +0000
Message-ID: <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
In-Reply-To: <64704@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704/commits/df32807154adf50265d25f993f152af5efc28962
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credit to [justinwoo/easy-purescript-nix][1].

[1]: https://github.com/justinwoo/easy-purescript-nix
---
 pkgs/development/web/spago/default.nix | 55 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/web/spago/default.nix

diff --git a/pkgs/development/web/spago/default.nix b/pkgs/development/web/spago/default.nix
new file mode 100644
index 000000000000..51b25be0c06c
--- /dev/null
+++ b/pkgs/development/web/spago/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, gmp, zlib, ncurses5 }:
+
+let
+  patchelf = libPath: if stdenv.isDarwin
+    then ""
+    else ''
+          chmod u+w $SPAGO
+          patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath ${libPath} $SPAGO
+          chmod u-w $SPAGO
+        '';
+
+in stdenv.mkDerivation rec {
+  pname = "spago";
+
+  version = "0.8.5.0";
+
+  src = if stdenv.isDarwin
+    then builtins.fetchurl {
+      url = "https://github.com/spacchetti/spago/releases/download/0.8.5.0/osx.tar.gz";
+      sha256 = "0a6s4xpzdvbyh16ffcn0qsc3f9q15chg0qfaxhrgc8a7qg84ym5n";
+    }
+    else builtins.fetchurl {
+      url = "https://github.com/spacchetti/spago/releases/download/0.8.5.0/linux.tar.gz";
+      sha256 = "0r66pmjfwv89c1h71s95nkq9hgbk7b8h9sk05bfmhsx2gprnd3bq";
+    };
+
+  buildInputs = [ gmp zlib ncurses5 ];
+  nativeBuildInputs = [ stdenv.cc.cc.lib ];
+
+  libPath = stdenv.lib.makeLibraryPath (buildInputs ++ nativeBuildInputs);
+
+  dontStrip = true;
+
+  unpackPhase = ''
+      mkdir -p $out/bin
+      tar xf $src -C $out/bin
+
+      SPAGO=$out/bin/spago
+      ${patchelf libPath}
+
+
+      mkdir -p $out/etc/bash_completion.d/
+      $SPAGO --bash-completion-script $SPAGO > $out/etc/bash_completion.d/spago-completion.bash
+    '';
+
+  dontInstall = true;
+
+  meta = with stdenv.lib; {
+    description = "PureScript package manager and build tool powered by Dhall and package-sets";
+    homepage = https://github.com/spacchetti/spago;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ shou ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b571d2f921..984781ef254c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7588,6 +7588,8 @@ in
   psc-package = haskell.lib.justStaticExecutables
     (haskellPackages.callPackage ../development/compilers/purescript/psc-package { });
 
+  spago = callPackage ../development/web/spago { };
+
   tamarin-prover =
     (haskellPackages.callPackage ../applications/science/logic/tamarin-prover {
       # NOTE: do not use the haskell packages 'graphviz' and 'maude'
