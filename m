From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: configureFlags needed for compiling Haskell readline on Mac OS X
Date: Mon, 02 Feb 2015 11:02:47 +0000
Message-ID: <6085.c72439458@nixpkgs.nixlore.dev>
In-Reply-To: <6085@nixpkgs.nixlore.dev>
References: <6085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6085#issuecomment-72439458
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin, `hackage-packages.nix` _is_ generated automatically. The source of these changes is here: https://github.com/NixOS/cabal2nix/commit/bfc0e4c2e7d7011c24ebaac6310dcbff588eb16b.

If you want to achieve the same thing with a local override, then

```
readline = overrideCabal super.readline (drv: { extraLibraries = drv.extraLibraries ++ [pkgs.readline]; })
```

would do the trick.
