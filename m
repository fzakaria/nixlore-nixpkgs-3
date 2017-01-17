From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: add nix syntax hightlight, nano module: provide default
Date: Tue, 17 Jan 2017 21:25:33 +0000
Message-ID: <21912.rc96514089@nixpkgs.nixlore.dev>
In-Reply-To: <21912.rc96242070@nixpkgs.nixlore.dev>
References: <21912@nixpkgs.nixlore.dev> <21912.rc96242070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21912#discussion_r96514089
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

It's not necessary to set `defaultText` now; it's a hack to avoid incurring lots of work to render the manual (typically whenever the default value refers to a package or other non-trivial artefact).
