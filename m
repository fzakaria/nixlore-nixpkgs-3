From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix in release20.03 is built using GHC881 which is not in cache
Date: Fri, 08 May 2020 01:15:24 +0000
Message-ID: <87184.c625575910@nixpkgs.nixlore.dev>
In-Reply-To: <87184@nixpkgs.nixlore.dev>
References: <87184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87184#issuecomment-625575910
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason cabal2nix comes from 8.8.1 (and not 8.6.5) is because it is kind of awkward to override Haskell packages in a package set when cabal2nix comes from that same package set:

https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602132784

> Looks like it's failing because bootstrapping ghc 8.8.1 segfaults?

I'm not sure why this would be happening, but an easy workaround here is to just send a PR that gets `cabal2nix` from ghc-8.8.3 instead of ghc-8.8.1.
