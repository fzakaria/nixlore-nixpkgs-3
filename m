From: "bergmark" <bergmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Thu, 01 May 2014 12:20:01 +0000
Message-ID: <2294.c41905541@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41905541
X-GitHub-Login: bergmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, theres as far as I know no way to enforce this dependency, What we would like to do is to generate a `Paths_fay_base` module and import that from fay, but we can't because
1. That would introduce a cyclic dependency
2. That would require `fay-base` to depend on `base` resulting in ambiguous module names.

And this is why the executable/library provides ways to specify which pkg-db or path to use to find fay-base, where the default calls the `ghc-pkg` process and uses some heuristics.
