From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages are installing "LICENSE" in /share/doc
Date: Fri, 16 Feb 2018 03:03:18 +0000
Message-ID: <35024.c366132403@nixpkgs.nixlore.dev>
In-Reply-To: <35024@nixpkgs.nixlore.dev>
References: <35024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35024#issuecomment-366132403
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the shortest example of what happens:
```
$ nix-build -E 'with import <nixpkgs> {}; buildEnv { name = "test"; paths = (with haskellPackages; [ hlint cabal-install hoogle ]); extraOutputsToInstall = [ "doc" ]; }'
these derivations will be built:
  /nix/store/lcr1icgb19b9n7clfidcdl1j05idrmnc-test.drv
building '/nix/store/lcr1icgb19b9n7clfidcdl1j05idrmnc-test.drv'...
collision between `/nix/store/2631yg65iv7868v9773vsly4m3dv0yzc-cabal-install-2.0.0.1-doc/share/doc/LICENSE' and `/nix/store/n9jq7gsa1vy77b4jpdydk547m7h1gwc4-hlint-2.1-doc/share/doc/LICENSE'
builder for '/nix/store/lcr1icgb19b9n7clfidcdl1j05idrmnc-test.drv' failed with exit code 25
error: build of '/nix/store/lcr1icgb19b9n7clfidcdl1j05idrmnc-test.drv' failed
```
