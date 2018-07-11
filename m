From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 18:35:57 +0000
Message-ID: <43070.c404269026@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-404269026
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti
`callHackage` works.
`ghcWithPackages` does not. The problem is that dependency propagation doesn’t work for boot packages, e.g. if a package I am adding depends on `binary`, `binary` will be propagated, but `binary` depends on `containers` and containers will not be, because we don’t know anything about dependencies between boot packages.

I think it might be time we stop pulling boot packages from ghc build and instead just grab the matching version from Hackage and compile it again... The number of boot packages that cannot be built this way is hopefully small and we’ll have to handle them separately. Any ideas?
