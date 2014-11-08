From: "Levi Campbell" <levicc00123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Added ghc-mod, which allows tighter integreation with emacs, vim, and sublime with GHC.
Date: Sat, 08 Nov 2014 20:55:43 +0000
Message-ID: <4899.patch.add5b2fd3dc6@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899/commits/add5b2fd3dc66d47bcff34b887da2b498fe239dc
X-GitHub-Login: levicc00123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/ghc-mod/6.2.1.1.nix         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/ghc-mod/6.2.1.1.nix

diff --git a/pkgs/development/tools/haskell/ghc-mod/6.2.1.1.nix b/pkgs/development/tools/haskell/ghc-mod/6.2.1.1.nix
new file mode 100644
index 000000000000..038d77be54eb
--- /dev/null
+++ b/pkgs/development/tools/haskell/ghc-mod/6.2.1.1.nix
@@ -0,0 +1,48 @@
+{ cabal, async, Cabal, convertible, dataDefault, deepseq, djinnGhc
+, doctest, emacs, filepath, ghcPaths, ghcSybUtils, haskellSrcExts
+, hlint, hspec, ioChoice, monadControl, monadJournal, mtl, split
+, syb, temporary, text, time, transformers, transformersBase
+}:
+
+cabal.mkDerivation (self: {
+  pname = "ghc-mod";
+  version = "5.2.1.1";
+  sha256 = "09dg54970s4n54xxmalr5a2g4r5jnwccl9984shmmv0vsr3h5k26";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [
+    async Cabal convertible dataDefault deepseq djinnGhc filepath
+    ghcPaths ghcSybUtils haskellSrcExts hlint ioChoice monadControl
+    monadJournal mtl split syb temporary text time transformers
+    transformersBase
+  ];
+  testDepends = [
+    Cabal convertible deepseq djinnGhc doctest filepath ghcPaths
+    ghcSybUtils haskellSrcExts hlint hspec ioChoice monadControl
+    monadJournal mtl split syb temporary text time transformers
+    transformersBase
+  ];
+  buildTools = [ emacs ];
+  postInstall = ''
+    cd $out/share/$pname-$version
+    make
+    rm Makefile
+    cd ..
+    ensureDir "$out/share/emacs"
+    mv $pname-$version emacs/site-lisp
+    mv $out/bin/ghc-mod $out/bin/.ghc-mod-wrapped
+    cat - > $out/bin/ghc-mod <<EOF
+    #! ${self.stdenv.shell}
+    COMMAND=\$1
+    shift
+    eval exec $out/bin/.ghc-mod-wrapped \$COMMAND \$( ${self.ghc.GHCGetPackages} ${self.ghc.version} | tr " " "\n" | tail -n +2 | paste -d " " - - | sed 's/.*/-g "&"/' | tr "\n" " ") "\$@"
+    EOF
+    chmod +x $out/bin/ghc-mod
+  '';
+  meta = {
+    homepage = "http://www.mew.org/~kazu/proj/ghc-mod/";
+    description = "Happy Haskell Programming";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
