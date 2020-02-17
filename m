From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just adding a vimplugin.
Date: Mon, 17 Feb 2020 17:51:45 +0000
Message-ID: <80368.rc380311025@nixpkgs.nixlore.dev>
In-Reply-To: <80368.patch.f4ac43922e85@nixpkgs.nixlore.dev>
References: <80368@nixpkgs.nixlore.dev> <80368.patch.f4ac43922e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80368#discussion_r380311025
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -2157,6 +2157,17 @@ let
>      };
>    };
>  
> +  notational-fzf-vim = buildVimPluginFrom2Nix {
> +    pname = "notational-fzf-vim";
> +    version = "2019-12-03";
> +    src = fetchFromGitHub {

the update script will automatically determine the rev based on the date. Please change commit message to:
```
vimPlugins.notational-fzf-vim: init at 2019-12-03
```
