From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 15:16:47 +0000
Message-ID: <75164.rc435989942@nixpkgs.nixlore.dev>
In-Reply-To: <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r435989942
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -6,6 +6,11 @@
>  
>  # now defaults to false because some tests can be flaky (clipboard etc)
>  , doCheck ? false
> +, nodejs ? null, fish ? null
> +
> +# set devMode to true to pull the software used to develop on neovim
> +, devMode ? false

I think most of the functionality this flag suggests can be coupled with that of `doCheck`, so:
```suggestion
```
