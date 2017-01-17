From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: add nix syntax hightlight, nano module: provide default
Date: Tue, 17 Jan 2017 21:29:34 +0000
Message-ID: <21912.rc96514861@nixpkgs.nixlore.dev>
In-Reply-To: <21912.rc96242070@nixpkgs.nixlore.dev>
References: <21912@nixpkgs.nixlore.dev> <21912.rc96242070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21912#discussion_r96514861
X-GitHub-Login: joachifm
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

It's also to make build artefacts render better; package values tend to not look very good when rendered directly, to the point of being useless to the reader (compare the rendered result of `default = pkgs.foo` versus `defaultText = "pkgs.foo"`).
