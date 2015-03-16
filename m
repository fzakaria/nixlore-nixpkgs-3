From: "jmcloughlin" <jmcloughlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -u fails due to haskell-mtl
Date: Mon, 16 Mar 2015 19:56:30 +0000
Message-ID: <6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6840
X-GitHub-Login: jmcloughlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a handful of haskell packages installed (in my user environment, not in an isolated sandbox).

I'm on the binary channel http://nixos.org/channels/nixpkgs-unstable, and when I update (via nix-env -u), I get the following error related to haskell-mtl (ignore most of the derivations, they are related to julia).  I get the same error if I instead use source builds via git checkout.  

I notice there are three .nix expressions in the repository: 2.1.3.1 (my successfully installed version), 2.2.0.1 (which doesn't show up in a nix-env package search), and 2.2.2.1 (which my system is trying to upgrade to).

If this all works in isolated sandboxes, I will switch to those, but thought I should flag it.

upgrading ‘haskell-mtl-ghc7.8.4-2.1.3.1-shared’ to ‘haskell-mtl-ghc7.8.4-2.2.1-shared’
upgrading ‘julia-0.3.5’ to ‘julia-0.3.6’
these derivations will be built:
  /nix/store/g91psawjphk9w2yqjhwl26zymr83xkq9-openblas-v0.2.13.tar.gz.drv
  /nix/store/kfgv52ka6cxr602j873qha29fscgc36i-haskell-mtl-ghc7.8.4-2.2.1-shared.drv
  /nix/store/nsdlw2fn1w9ki90yb8zl64gksb5h7c31-patchelf-0.8.tar.bz2.drv
  /nix/store/w74hngbqm928hcanzg8fjq61b5q30x5c-suitesparse-4.2.1.drv
  /nix/store/xr0d1cqlbn8w6pcqi93jhqk3na58b6aj-pcre-8.36.tar.bz2.drv
  /nix/store/zv8kfhnqazwla3nwymb233n7y2anqr3h-utf8proc-v1.1.6.tar.gz.drv
  /nix/store/l811wvxyfvyyfab5ghddy1rk2jc5xyr0-julia-0.3.6.drv
building path(s) ‘/nix/store/w76zzv9v2pcarkc9n9vlaqqzl0r4ld49-haskell-mtl-ghc7.8.4-2.2.1-shared’
unpacking sources
unpacking source archive /nix/store/i9nw1ykj1l22fv0dcf7539dsz9a289rd-mtl-2.2.1.tar.gz
source root is mtl-2.2.1
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-mtl-ghc7.8.4-2.2.1-shared.drv-0/Main.o )
Linking Setup ...
configure flags: --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests  --with-gcc=gcc --ghc-option=-optl=-Wl,-rpath=/nix/store/w76zzv9v2pcarkc9n9vlaqqzl0r4ld49-haskell-mtl-ghc7.8.4-2.2.1-shared/lib/ghc-7.8.4/mtl-2.2.1
Configuring mtl-2.2.1...
Setup: At least the following dependencies are missing:
transformers ==0.4.*
builder for ‘/nix/store/kfgv52ka6cxr602j873qha29fscgc36i-haskell-mtl-ghc7.8.4-2.2.1-shared.drv’ failed with exit code 1
error: build of ‘/nix/store/kfgv52ka6cxr602j873qha29fscgc36i-haskell-mtl-ghc7.8.4-2.2.1-shared.drv’ failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6840
