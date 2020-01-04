From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gi-gdkx11: Default to 3.X version
Date: Sat, 04 Jan 2020 01:16:44 +0000
Message-ID: <76883.c570743944@nixpkgs.nixlore.dev>
In-Reply-To: <76883@nixpkgs.nixlore.dev>
References: <76883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76883#issuecomment-570743944
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman Thanks for trying to fix this.

However, the `default-package-overrides` section is generated semi-automatically and shouldn't be added to by hand.

I just sent a PR adding a comment to try to clarify this.  Please feel free to comment on this PR if anything is still unclear: https://github.com/NixOS/nixpkgs/pull/76912.

As for `gi-gdkx11`, there isn't a good way to default to an older version of a package that is not on Stackage.  I'd urge you to try to get upstream to the package into Stackage so that we don't have to necessarily do anything here in nixpkgs.

If you wanted to explicitly generate an older version of a package, you can add it to this list: https://github.com/NixOS/nixpkgs/blob/8a4d94c5afbfa218609f62da7fc8185214336a52/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2494
