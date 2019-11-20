From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Wed, 20 Nov 2019 19:24:04 +0000
Message-ID: <72506.rc348700119@nixpkgs.nixlore.dev>
In-Reply-To: <72506.patch.347479b6e0a2@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev> <72506.patch.347479b6e0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#discussion_r348700119
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -134,6 +135,12 @@ self: super: {
>      };
>    };
>  
> +  coc-prettier = buildVimPluginFrom2Nix {
> +    pname = "coc-prettier";
> +    version = nodePackages.coc-prettier.version;
> +    src = nodePackages.coc-prettier + "/lib/node_modules/coc-prettier";

not sure if this is right, but I think you were trying to create a path.
```suggestion
    src = "${nodePackages.coc-prettier}/lib/node_modules/coc-prettier";
```
