From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 03 Jan 2018 12:48:30 +0000
Message-ID: <33057.c355004287@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355004287
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master.

To recap latest developments:

This implementation still only forces checks on `.out` and `.drv` leaving everything else accessible but it now provides `meta.evaluates` which states whenever the package's `.out` and `.drv` are likely to evaluate successfully.

By default the latter is just the result of the forced `check-meta.nix`, but the new option `config.checkMetaRecursively` (off by default) asks to also check package dependencies (at the cost of 2x slowdown).

The immediate effect of merging this is that `nix-env -qa` will list broken packages. The latter bug is fixed with NixOS/nix#1771 which is to be merged _after_ this PR (or else `nix-env` will get 5x-7x slower).

Many more technical details and benchmarks are available in the commit message of NixOS/nix#1771.

Btw, a nice side-effect of `meta.evaluates` is that the reverted `relatedPackages` branch can now show whenever the related package is available on a given platform directly in the manual, which is rather cute. Moreover, now we can remove (or mark as unavailable) the whole subtrees of NixOS options from the `configuration.nix(5)` manual if the service is not available on the target platform.

Anything else holding this up?
