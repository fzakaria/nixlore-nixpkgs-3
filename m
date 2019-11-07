From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 20:55:03 +0000
Message-ID: <72923.c551259596@nixpkgs.nixlore.dev>
In-Reply-To: <72923@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#issuecomment-551259596
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astro Thanks for updating this.

However, you'll need to do the following things before this can be merged in:

1. Change the base branch for this PR to `haskell-updates` instead of `master`. Then actually rebase the commit in this PR onto the `haskell-updates` branch.
2. Make sure not to modify the `pkgs/development/haskell-modules/hackage-packages.nix` file, since this is done manually once-a-week or so by @peti.
3. Make sure not to regenerate the `default-package-overrides` section of the `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` file, since this is also done by @peti.

> We still would love to have unbroken Hail in 19.09 rather soon than waiting for a single maintainer.

As soon as the above are fixed, I think this should be fine to be merged in.  Although when a new release of `hail` is made, we'd be very grateful if you could send another PR removing the patches added in this PR.  (I imagine the patches will fail to apply, `hail` will fail to compile, and it might be marked `broken` again.)
