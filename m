From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Fri, 06 Jul 2018 10:41:47 +0000
Message-ID: <43017.c402998323@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402998323
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of the reason why I changed it to passing the compiler explicitly – this way it is easier to track what is going on instead of trying to figure out which ghc comes from which package set and what it means.

Regarding the name, I would really prefer those “meta” names to have something special in them, e.g. `_compiler` (or just not be there and be passed explicitly), because it works only until someone uploads a package called `compiler` to Hackage 🤷‍♂️.

Another option would be not to pass the compiler explicitly and not put it into the package set, but instead pass a package-set-selector (for example just the name, e.g. `"ghc822"`) and `pkgs` to let the expression do `pkgs{,.buildPackages}.haskell.{compiler,packages}."${selector}"` whenever it needs a package or the compiler. What do you think?
