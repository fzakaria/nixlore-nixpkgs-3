From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 12:27:33 +0000
Message-ID: <81322.c592940260@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#issuecomment-592940260
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Just for clarification, is it generally okay for people to edit `hackage-packages.nix` by hand to mark a package as not broken, as long as they make sure to also edit `configuration-hackage2nix.nix` and mark the package as not broken?

I was under the impression that we don't want people to edit `hackage-packages.nix` (even to simply mark packages as non-broken at the same time they are marked non-broken in `configuration-hackage2nix.nix`) because it occasionally causes merge conflicts.

However, if the file is completely regenerated automatically, maybe this isn't actually a concern?

-----------------------------------

The good thing about marking something as non-broken in `hackage-packages.nix` as well is that you can build the package with ofborg as a double check that it actually builds.
