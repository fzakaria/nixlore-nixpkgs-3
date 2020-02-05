From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell cassava package not loading in nix-shell
Date: Wed, 05 Feb 2020 16:18:13 +0000
Message-ID: <79283.c582486691@nixpkgs.nixlore.dev>
In-Reply-To: <79283@nixpkgs.nixlore.dev>
References: <79283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79283#issuecomment-582486691
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, you need to use ghcWithPackages to get ghc to recognize this:

```
nix-shell -p '(haskellPackages.ghcWithPackages (p: [p.cassava]))'
```

This is similar to how Python and some other languages work.
