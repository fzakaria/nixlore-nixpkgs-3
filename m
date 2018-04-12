From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: apply platform config to cross system
Date: Thu, 12 Apr 2018 03:10:41 +0000
Message-ID: <38818.c380662804@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818#issuecomment-380662804
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I never thought `crossSystem` was the right idea for a top level argument, but I kept it for backwards compat. What if instead we make `runSystem: attrs` (née `localSystem`) and `buildSystem: attrs or null` (*before*, rather than after `runSystem`). Then this PR isn't needed:
```nix
let
  runSystem = lib.systems.elaborate
    (builtins.intersectAttrs { platform = null; } config // args.runSystem);
```
as is done today (with `localSystem`) is unconditional.

@shlevy @dtzWill @matthewbauer @bgamari @dezgeg @edolstra what do you all think?
