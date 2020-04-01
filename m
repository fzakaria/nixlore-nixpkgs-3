From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 01 Apr 2020 10:48:20 +0000
Message-ID: <74316.rc401524645@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc389383040@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc389383040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r401524645
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -42,8 +42,127 @@ let
>      (assertValueOneOf "VirtualEthernet" boolValues)
>    ];
>  
> +  bindMounts = mkOption {
> +    type = with types; attrsOf (submodule {
> +      options = {
> +        source = mkOption {
> +          type = either str path;

Thanks, dropped it for simplicity.

> The path will be copied to the Nix-Store and the store-path will be mounted when using `types.path` here.

A bit surprising for me.
