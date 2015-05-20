From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Wed, 20 May 2015 12:59:51 +0000
Message-ID: <7810.c103875818@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-103875818
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into a similar looking issue with building GHC 7.4.2 to bootstrap 7.8.4 and 7.10.1:

```
$ git status
HEAD detached at f93a8ee
nothing to commit, working directory clean
$ nix-env -f . -i -A haskellngPackages.cabal2nix
replacing old ‘cabal2nix-1.73’
installing ‘cabal2nix-20150505’
these derivations will be built:
[...]
building path(s) ‘/nix/store/ygp6s44nxv4z7am2g8g52iwqkbgxj04h-ghc-7.4.2-binary’
unpacking sources
unpacking source archive /nix/store/4zj30pw1rzvqshnrcsl9dw1ahdxhlz0z-ghc-7.4.2-i386-unknown-linux.tar.bz2
source root is ghc-7.4.2
[....]
configuring
checking for path to top of build tree... /tmp/nix-build-ghc-7.4.2-binary.drv-0/ghc-7.4.2
ghc/stage2/build/tmp/ghc-stage2: error while loading shared libraries: libncurses.so.5: cannot open shared object file: No such file or directory
Can't work out build platform
builder for ‘/nix/store/vawns4div0z5cq1w1wvch0jgw7zq40fj-ghc-7.4.2-binary.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vdgwwldb3a8fwv9bvmrc21cqqmb0zidl-ghc-7.8.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/68pkhyfymp5vrbysyzgrsbd621gxvqyw-ghc-7.10.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xqy54j75y81nanr4fzb3blniafjl9mh4-cabal2nix-20150505.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xqy54j75y81nanr4fzb3blniafjl9mh4-cabal2nix-20150505.drv’ failed
```
