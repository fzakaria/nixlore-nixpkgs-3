From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 12:58:04 +0000
Message-ID: <52767.rc243825300@nixpkgs.nixlore.dev>
In-Reply-To: <52767.patch.58b4351b38b3@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.patch.58b4351b38b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243825300
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -25,14 +25,31 @@ in
> [...]
> -{
> +rec {
> +
> +  # list of plugins that are needed as dependencies somewhere
> +  # This is necessary (as opposed to `with generated;`) because
> +  # there would otherwise be conflicts with `rec`. `rec` is necessary
> +  # however to make sure overriden plugins can be used as dependencies.
> +  # This should use a proper package set with fixed-points instead.

@FRidh would it be relatively simple to do that here? Basically `generated.nix` should generate a package set and this should be an overlay to that package set.
