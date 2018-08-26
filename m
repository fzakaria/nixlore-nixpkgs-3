From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Sun, 26 Aug 2018 12:47:00 +0000
Message-ID: <44529.c416036571@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-416036571
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the updated status:

1. The PR that adds gtk to the propagatedBuildInputs of vte has been merged in: #44803

1. The PR to cabal2nix has been merged in: NixOS/cabal2nix#368

1. This PR is still waiting to be merged in.  It removes `gi-vte` from the `dont-build` section of `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.  Ideally `termonad` would also be removed from this section.

    I'm not sure of the timing that this PR should be merged in.  I think it would probably be best if it was merged in after hackage2nix was run with NixOS/cabal2nix#368.  Hopefully that happens in the next few days, so I can get `gi-vte` and `termonad` working before 18.09 is cut.
