From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: add nix syntax hightlight, nano module: provide default
Date: Tue, 17 Jan 2017 18:17:43 +0000
Message-ID: <21912.rc96474679@nixpkgs.nixlore.dev>
In-Reply-To: <21912.rc96242070@nixpkgs.nixlore.dev>
References: <21912@nixpkgs.nixlore.dev> <21912.rc96242070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21912#discussion_r96474679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -12,16 +12,16 @@ in
> [...]
>        nanorc = lib.mkOption {
>          type = lib.types.lines;
> -        default = "";
> +        default = ''
> +          set nowrap
> +          set tabstospaces
> +          set tabsize 2
> +          include "${pkgs.nano}/share/nano/*.nanorc"

@joachifm 
> Perhaps enabling syntax highlighting could be made into an option?

Added, thank you!

> Note that now nix must build nano to generate the manual; usually, we use defaultText to work around that.

Should I just put `defaultText = "something";`? I see manual gets rebuilded only when I change default value in module file, not when I overwrite `programs.nano.nanorc` in configuration.nix
