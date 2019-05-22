From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vim plugins
Date: Wed, 22 May 2019 00:25:20 +0000
Message-ID: <61796.rc286272996@nixpkgs.nixlore.dev>
In-Reply-To: <61796.rc285985000@nixpkgs.nixlore.dev>
References: <61796@nixpkgs.nixlore.dev> <61796.rc285985000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61796#discussion_r286272996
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

I mean it feels hackish while solving very little (and maybe add confusion as to why the neovim node provider isn't used). It's not possible to provide an out of the box experience for coc.nvim. If you want I can add some documentation on the wiki.
