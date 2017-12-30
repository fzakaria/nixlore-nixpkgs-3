From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sat, 30 Dec 2017 10:37:18 +0000
Message-ID: <33057.c354539167@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354539167
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> changing `nix-env` would be cleaner, but such a change would be probably much more difficult to push through, especially to 1.11.*

A question after reading #22277.

Why can't we just add `pkg.strict` attr with `extendDerivation` (or `mkDerivation`) that is equivalent to the current top-level strict attr access on master? This way `nix-env` will need a tiny backwards-compatible change of `(pkg.strict or pkg).name` instead of `pkg.name`.
Old `nix-env`s will list broken packages on new `nixpkgs`, but who cares.

A much more ugly way is to put all the effects of this patchset into `pkg.lazy` attr and use that for `relatedPackages`. No changes to `nix-env` are going to be needed, but the rest is going to be really ugly (lazification as here first, followed by copy-paste into `.lazy`, followed by forcing some of the attrs in the top-level drv just for `nix-env`, ugh).
