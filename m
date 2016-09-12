From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add arguments for run- and test-time dependencies.
Date: Mon, 12 Sep 2016 08:04:12 +0000
Message-ID: <18520.c246276121@nixpkgs.nixlore.dev>
In-Reply-To: <18520@nixpkgs.nixlore.dev>
References: <18520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18520#issuecomment-246276121
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unhappy with this approach for the following reasons:
- Wrapping an executable is going to fix that particular use case, but very often Haskell packages offer similar functionality in a library, too, which defines the actual functions that the executable merely provides a standardized front-end too. For users of the library, this solution is not going to work, so the solution is incomplete.
- `testtimeDepends` doesn't serve any purpose. Instead, the proper attribute `testToolDepends` should be used.
- Haskell builds are auto-generated, but our generator is never going to produce any of these fields because that information is not available from Cabal files. So the only place this kind of information could possibly be specified is in overrides -- which means that adding attributes to the generic Haskell builder is unnecessary. Instead, this should be implemented as an external combinator function that lives in, say, haskell.lib.
- There is nothing Haskell-specific about the generation of these wrapper scripts, so the generic Haskell builder is not the right place to host that functionality.
