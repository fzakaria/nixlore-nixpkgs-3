From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Wed, 06 Nov 2019 20:40:42 +0000
Message-ID: <72923.r312728440@nixpkgs.nixlore.dev>
In-Reply-To: <72923@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#pullrequestreview-312728440
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@astro In order to get this merged, could you do the following things:

1. For each patch, add a link to the PR it comes from and a short description of why it is needed (what it does).
2. Ask upstream to make a new release of `hail` with these patches pulled in.  Since these patches appear to only be dependency version fixes, it could just be a Hackage revision instead of a full release.  If you added a comment to this PR explaining this, and saying which version of `hail` you expect to be working without applying these patches, it would be helpful for the nixpkgs maintainers to know when we can remove these patches.
3. Remove this line: https://github.com/NixOS/nixpkgs/blob/2e52f98ddbe9ddd91f65f8df471d84e1e4077bdf/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L5356.  You can find an explanation of this here: https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968.
4. Change the base branch for this PR to `haskell-updates` instead of `master`.  Then actually rebase the commit in this PR onto the `haskell-updates` branch.
