From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 23:13:19 +0000
Message-ID: <68935.r288947746@nixpkgs.nixlore.dev>
In-Reply-To: <68935@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#pullrequestreview-288947746
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@luc-tielen Thanks for working on this.

I tried compiling all the packages touched in this PR with the following command:

```console
$ nix-build -E 'with (import ./. {}); haskell.packages.ghc881.ghcWithPackages (p: with p; [cabal-doctest yaml alex haskell-src-meta happy haskell-src-exts vector-th-unbox socks attoparsec vault tasty-hedgehog])'
```

Everything compiled successfully.  I also confirmed that `ats-pkg` could be built.

@peti This should be ready to merge.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
