From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Thu, 20 Feb 2020 22:21:59 +0000
Message-ID: <80657.rc382291267@nixpkgs.nixlore.dev>
In-Reply-To: <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev> <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#discussion_r382291267
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -249,6 +252,10 @@ self: super: {
>    ncm2-ultisnips = super.ncm2-ultisnips.overrideAttrs(old: {
>      dependencies = with super; [ ultisnips ];
>    });
> +  
> +  notational-fzf-vim = super.notational-fzf-vim.overrideAttrs(old: {
> +    dependencies = with super; [ ripgrep fzf fzf-vim ];

I would say `with self` instead as we want to use the last defined packages.
