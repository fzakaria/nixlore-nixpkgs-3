From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 15:26:05 +0000
Message-ID: <43070.c404210757@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-404210757
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t say that I tested it a lot, as it was meant mostly as a PoC and RFC.

I built a couple of heavy packages (`pandoc`, `stack`) with the default GHC and only instantiated them with all other versions. I also checked a couple of things interactively in `nix-shell` (to persuade myself that things actually work as expected). Oh and I know for sure that this fixes the original issue it was intended to fix, i.e. our build (which is the source of all the issues I have been filing lately) succeeds with current master with this patch applied.
