From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.coc-*: add npm dependencies
Date: Sat, 14 Mar 2020 23:25:42 +0000
Message-ID: <82578.rc392627347@nixpkgs.nixlore.dev>
In-Reply-To: <82578.patch.d8b41ad219f3@nixpkgs.nixlore.dev>
References: <82578@nixpkgs.nixlore.dev> <82578.patch.d8b41ad219f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82578#discussion_r392627347
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -125,6 +126,78 @@ self: super: {
>      '';
>    });
>  
> +  coc-css = buildVimPluginFrom2Nix {
> +    pname = "coc-css";
> +    version = nodePackages.coc-css.version;

apparently, this cannot be seen:
```
attribute 'coc-css' missing ... pkgs/misc/vim-plugins/overrides.nix:131:15
```

https://gist.github.com/GrahamcOfBorg/69f8e0bd962f1ce6fc88277a0d6fecce
