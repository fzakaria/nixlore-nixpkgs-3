From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build haskellPackages.mighttpd2 on 16.09 (16.09.741.354fd37)
Date: Tue, 18 Oct 2016 00:03:29 +0000
Message-ID: <19611.c254369610@nixpkgs.nixlore.dev>
In-Reply-To: <19611@nixpkgs.nixlore.dev>
References: <19611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19611#issuecomment-254369610
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I'm not entirely familiar with the Haskell infrastructure on Nix, but I don't think it's an upstream issue. In particular when I build `wai-app-file-cgi` directly using a `cabal` sandbox, everything builds just fine (if I supply `zlib`).

It looks like some weird interaction where Nixpkgs is getting a bunch of things from Stackage and then getting anything else on Hackage not in Stackage (at least that's what I gleaned from [this](http://cryp.to/nixcon-2015-slides.pdf)). The problem here is that `wai-app-file-cgi` is not in Stackage and depends on version 0.5.x of `http-client` as indicated in its `.cabal` file. `http-client` _is_ in Stackage, but only version 0.4.x. In the `cabal2nix` process all version bounds are forgotten. Therefore `wai-app-file-cgi` gets built against version 0.4.x of `http-client` and bombs out.
