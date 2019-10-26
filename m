From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sat, 26 Oct 2019 08:28:06 +0000
Message-ID: <71967.rc339292020@nixpkgs.nixlore.dev>
In-Reply-To: <71967.rc338998525@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.rc338998525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r339292020
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -185893,7 +185894,7 @@ self: {
>           base containers doctest ghc ghc-tcplugins-extra hspec
>           inspection-testing polysemy should-not-typecheck syb transformers
>         ];
> -       testToolDepends = [ hspec-discover ];
> +       testToolDepends = [ hspec-discover cabal-doctest ];

`cabal-doctest` should probably go into `setupHaskellDepends` since it's a part of the `Setup.hs` build. This means that this dependency will be required regardless of whether testing is enabled or disabled.
