From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Fri, 25 Oct 2019 10:58:32 +0000
Message-ID: <71967.rc338997164@nixpkgs.nixlore.dev>
In-Reply-To: <71967.patch.94455d04b20b@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.patch.94455d04b20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r338997164
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1272,8 +1272,17 @@ self: super: {
> [...]
> +
> +  # The polysemy-plugin tests failed because it couldn't find
> +  # the polysemy-plugin package in the doctests:
> +  # https://github.com/NixOS/nixpkgs/issues/71164
> +  # I've addressed this with a PR upstream:
> +  # https://github.com/polysemy-research/polysemy/pull/265
> +  # The patch of which is applied here.
> +  polysemy-plugin = appendPatch super.polysemy-plugin ./patches/polysemy-plugin.patch;

If possible, we don't like to carry around packages in the nixpkgs repo.

Also, it is generally easier for us to just disable the tests with `dontCheck` instead of trying to patch them.

Please change this to the `dontCheck` approach (or you could wait until https://github.com/polysemy-research/polysemy/pull/265 is merged and a new release is made).
