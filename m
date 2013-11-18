From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Use propagatedUserEnvPkgs?
Date: Mon, 18 Nov 2013 10:26:01 +0000
Message-ID: <1230.c28687510@nixpkgs.nixlore.dev>
In-Reply-To: <1230@nixpkgs.nixlore.dev>
References: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230#issuecomment-28687510
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc-wapper` does not know any packages except those that are installed into its profile. One could argue about whether this behavior is desirable or not, but it has been like this for a long time (several years), so I feel reluctant to change it.

The `ghcWithPackages` wrapper, on the other hand, has always picked up all dependencies and included them in the generated environment, i.e. the derivation

```
haskellPackages_ghc763.ghcWithPackages (hp: with hp; [xmonad]);
```

contains everything that's required to re-build xmonad.
