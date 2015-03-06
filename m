From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: happy-1.19.5 test suite fails for me on Fedora 21
Date: Fri, 06 Mar 2015 07:50:00 +0000
Message-ID: <6687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6687
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I try to install cabal2nix on Fedora 21 with
`nix-env -iA nixpkgs.haskellngPackages.cabal2nix`, a build of
“happy-1.19.5”, apparently a dependency of cabal2nix, fails in
its test suite, apparently due to some things thinking that
`/bin/sh` doesn’t exist (`/bin/sh` does exist, but is a symbolic
link to Bash).

The final screenful of output from
`nix-env -iA nixpkgs.haskellngPackages.cabal2nix` was as
follows:

```
No pkg-config found
Using ranlib found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/k9ama576yfrfx1837rg4rrilma8pnwks-gnutar-1.27.1/bin/tar
No uhc found
/nix/store/frmyf8fdq5xhm035mr87wn6kj0c278g7-stdenv/setup: /nix/store/6y37f4lbj1gampn4b79xy9qcyib44qby-gnugrep-2.20/bin/egrep: /bin/sh: bad interpreter: No such file or directory
building
Building happy-1.19.5...
Preprocessing executable 'happy' for happy-1.19.5...
[ 1 of 18] Compiling GenUtils         ( src/GenUtils.lhs, dist/build/happy/happy-tmp/GenUtils.dyn_o )
[ 2 of 18] Compiling NameSet          ( src/NameSet.hs, dist/build/happy/happy-tmp/NameSet.dyn_o )
[ 3 of 18] Compiling Target           ( src/Target.lhs, dist/build/happy/happy-tmp/Target.dyn_o )
[ 4 of 18] Compiling AbsSyn           ( src/AbsSyn.lhs, dist/build/happy/happy-tmp/AbsSyn.dyn_o )
[ 5 of 18] Compiling ParamRules       ( src/ParamRules.hs, dist/build/happy/happy-tmp/ParamRules.dyn_o )

src/ParamRules.hs:6:1: Warning:
    Module ‘Control.Monad.Instances’ is deprecated:
      This module now contains no instances and will be removed in the future
[ 6 of 18] Compiling ParseMonad       ( src/ParseMonad.hs, dist/build/happy/happy-tmp/ParseMonad.dyn_o )
[ 7 of 18] Compiling Lexer            ( src/Lexer.lhs, dist/build/happy/happy-tmp/Lexer.dyn_o )
[ 8 of 18] Compiling Parser           ( dist/build/happy/happy-tmp/Parser.hs, dist/build/happy/happy-tmp/Parser.dyn_o )
[ 9 of 18] Compiling AttrGrammar      ( src/AttrGrammar.lhs, dist/build/happy/happy-tmp/AttrGrammar.dyn_o )
[10 of 18] Compiling AttrGrammarParser ( dist/build/happy/happy-tmp/AttrGrammarParser.hs, dist/build/happy/happy-tmp/AttrGrammarParser.dyn_o )
[11 of 18] Compiling Grammar          ( src/Grammar.lhs, dist/build/happy/happy-tmp/Grammar.dyn_o )
[12 of 18] Compiling First            ( src/First.lhs, dist/build/happy/happy-tmp/First.dyn_o )
[13 of 18] Compiling LALR             ( src/LALR.lhs, dist/build/happy/happy-tmp/LALR.dyn_o )
[14 of 18] Compiling Paths_happy      ( dist/build/autogen/Paths_happy.hs, dist/build/happy/happy-tmp/Paths_happy.dyn_o )
[15 of 18] Compiling ProduceCode      ( src/ProduceCode.lhs, dist/build/happy/happy-tmp/ProduceCode.dyn_o )
[16 of 18] Compiling ProduceGLRCode   ( src/ProduceGLRCode.lhs, dist/build/happy/happy-tmp/ProduceGLRCode.dyn_o )
[17 of 18] Compiling Info             ( src/Info.lhs, dist/build/happy/happy-tmp/Info.dyn_o )
[18 of 18] Compiling Main             ( src/Main.lhs, dist/build/happy/happy-tmp/Main.dyn_o )
Linking dist/build/happy/happy ...
Preprocessing test suite 'tests' for happy-1.19.5...
[1 of 1] Compiling Main             ( test.hs, dist/build/tests/tests-tmp/Main.dyn_o )

test.hs:1:1: Warning:
    Module ‘System.Cmd’ is deprecated: Use "System.Process" instead
Linking dist/build/tests/tests ...
running tests
Running 1 test suites...
Test suite tests: RUNNING...
tests: /bin/sh: system: runInteractiveProcess: exec: does not exist (No such file or directory)
Test suite tests: FAIL
Test suite logged to: dist/test/happy-1.19.5-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/27vrjbpldjxva19mij39f7hx9199c13h-happy-1.19.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ja725nn9c1cqhv3adpn89afg77f5djfh-haskell-haskell-src-exts-1.16.0.1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/jy4alabri85xvn6xnjq6kfd0sf37h9x2-hostname-1.0.tar.gz’
cannot build derivation ‘/nix/store/nphrx06rk05v412kr2q0lk2kxscgp6yk-haskell-test-framework-th-0.2.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hmydppnmmmjyxi3rp4wl8pwh53y50q5k-haskell-monad-par-0.3.4.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/npk2rqpgyvf05mwx9v5k5l0dw2i5wzy7-cabal2nix-2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/npk2rqpgyvf05mwx9v5k5l0dw2i5wzy7-cabal2nix-2.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6687
