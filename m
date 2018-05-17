From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Thu, 17 May 2018 10:33:43 +0000
Message-ID: <40557.c389822152@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557#issuecomment-389822152
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it's exposed as a flag to the generic builder is that cabal2nix (or any other tool using generic builder) could support hpack detection and enable the switch for packages that use hpack (for haksell development).

If we use the combinator approach we lose composability due to stringly-typed abstraction of `preConfigure`, etc.

This change adds two lines and introduces no recompilations.
