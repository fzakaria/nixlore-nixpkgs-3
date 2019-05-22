From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vim plugins
Date: Wed, 22 May 2019 00:20:22 +0000
Message-ID: <61796.rc286272171@nixpkgs.nixlore.dev>
In-Reply-To: <61796.rc285985000@nixpkgs.nixlore.dev>
References: <61796@nixpkgs.nixlore.dev> <61796.rc285985000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61796#discussion_r286272171
X-GitHub-Login: teto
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

Maybe one could patch coc.nvim g:coc_node_path but I don't think we should as it's best to use the nodejs provider in neovim (I don't know how it works on vim, maybe they just set g:coc_node_path): it means setting neovim with `withNodeJs`. 
Anyway you can't get anything with this kind of plugins out of the box, so anyway the users will have to configure them. I would rather spend time on https://github.com/NixOS/nixpkgs/pull/55635
