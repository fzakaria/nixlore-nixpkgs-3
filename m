From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Fri, 22 Dec 2023 00:33:06 +0000
Message-ID: <81460.rc1434612569@nixpkgs.nixlore.dev>
In-Reply-To: <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1434612569
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -60,11 +160,21 @@ in {
>          '';
>        };
>  
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";
> +      settings = mkOption {
> +        type = types.attrs;

Thanks for this huge improvement! Please be aware that this `type.attrs` does not merge the `settings` as expected with other options, especially when the configuration is split between modules. Using a freeform submodule as suggested in the [RFC followed by this PR](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1) would solve that.
