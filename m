From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vim plugins
Date: Wed, 22 May 2019 11:39:00 +0000
Message-ID: <61796.rc286444769@nixpkgs.nixlore.dev>
In-Reply-To: <61796.rc285985000@nixpkgs.nixlore.dev>
References: <61796@nixpkgs.nixlore.dev> <61796.rc285985000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61796#discussion_r286444769
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -108,6 +109,22 @@ self: super: {
> [...]
> +  coc-nvim = let
> +    version = "v0.0.67";
> +    index_js = fetchzip {
> +        url = "https://github.com/neoclide/coc.nvim/releases/download/${version}/coc.tar.gz";
> +        sha256 = "0cqgrfyaq9nck1y6mb63gmwgdrxqzgdgns5gjshpp1xzfq6asrqj";
> +      };
> +  in super.coc-nvim.overrideAttrs(old: {
> +    # you still need to enable the node js provider in your nvim config

I thought more in the direction of giving a useful error message when the user hasn't made the appropriate configuration changes.

> Anyway you can't get anything with this kind of plugins out of the box

So this is the case with e.g. vim-plug too, not just a nix issue?

Anyway, I don't want to block  this. Feel free to merge if you think this is fine as is.
