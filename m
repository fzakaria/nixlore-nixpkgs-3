From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Sat, 07 Jul 2018 10:20:04 +0000
Message-ID: <43070.c403205164@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-403205164
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti All this story is not specific to `Setup.hs` and #42069 is essentially only about a regression introduced recently, but the issue is still present not only when building `Setup.hs`. The only reason Haskell packages can be compiled without this change is that `ghc` is being treated as a Haskell dependency; if we fix the generic builder to actually only add Haskell dependencies to pkgdb, none of the boot packages will get there because, as you know, they are `null`-ed out.
