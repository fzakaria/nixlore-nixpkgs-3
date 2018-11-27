From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Tue, 27 Nov 2018 22:34:03 +0000
Message-ID: <51079.c442243805@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-442243805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! I found the culprit. It's these lines originally introduced by @ElvishJerricco in https://github.com/NixOS/nixpkgs/pull/36393#discussion_r172656016:

https://github.com/NixOS/nixpkgs/blob/483914b30c793b1d88b9e37a4982052eb642d971/pkgs/development/haskell-modules/make-package-set.nix#L272-L277

It's to filter out dependencies that are in the selected package list, because those usually want to get build by cabal directly (for development), not through nix.

The `input.outPath != p.outPath` comparison requires both `input` and `p` to be evaluated as derivations, which means strictly. And because `p` comes from `selected` which comes from `packages` which comes from the package you use the `.env` of, the source of it gets evaluated.

Now how could we solve this:
- Do a smarter filter that doesn't need to compare derivations `a` with `a`'s direct dependencies (because those will never be equal)
- Just change the filter to a name comparison (`input.name != p.name`)
