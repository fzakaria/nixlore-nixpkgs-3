From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vim plugins
Date: Tue, 21 May 2019 11:54:09 +0000
Message-ID: <61796.rc285985000@nixpkgs.nixlore.dev>
In-Reply-To: <61796.patch.7ec21fa1625a@nixpkgs.nixlore.dev>
References: <61796@nixpkgs.nixlore.dev> <61796.patch.7ec21fa1625a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61796#discussion_r285985000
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

Any way to notify the user of this at runtime? Could be confusing otherwise.
