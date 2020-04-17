From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update Haskell package set to LTS 15.8 (plus other fixes)
Date: Fri, 17 Apr 2020 00:39:00 +0000
Message-ID: <85178.c614969756@nixpkgs.nixlore.dev>
In-Reply-To: <85178@nixpkgs.nixlore.dev>
References: <85178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85178#issuecomment-614969756
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'd like us to look into:

My [CI failure](https://buildkite.com/nh2/static-haskell-nix/builds/358#97768331-aaff-4e46-af14-502b2754c144) against `master` says:

```
Configuring ghc-lib-parser-ex-8.8.5.8...
Setup: Encountered missing dependencies:
ghc-lib-parser -any

builder for '/nix/store/4bhjr2nz9i2lyffp6ivqwxf7dxakx4ch-ghc-lib-parser-ex-8.8.5.8.drv' failed with exit code 1
```

And indeed, `hackage-packages.nix` doesn't list in `"ghc-lib-parser-ex"` a dependency on `ghc-lib-parser`, even though the cabal file of that version [lists the dependency](https://hackage.haskell.org/package/ghc-lib-parser-ex-8.8.5.8).
