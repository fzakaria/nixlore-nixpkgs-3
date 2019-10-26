From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sat, 26 Oct 2019 08:24:27 +0000
Message-ID: <71967.rc339291911@nixpkgs.nixlore.dev>
In-Reply-To: <71967.rc338997164@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.rc338997164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r339291911
X-GitHub-Login: peti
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

> It is generally easier for us to just disable the tests with dontCheck instead of trying to patch them.

That is true, we hardly ever patch test suites simply because that tends to be more effort than just disabling them. There is one argument to favor of patching over disabling, though: When a new version of the package comes out that incorporates the fixes, our patch will fail to apply -- which means that someone notices that the corresponding override can be deleted. That is not true for `dontCheck`; those overrides won't fail when a new version comes out and therefore we usually don't remove them even though the override has become obsolete.
