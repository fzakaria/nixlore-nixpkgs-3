From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Fri, 19 Apr 2024 14:33:46 +0000
Message-ID: <81460.rc1572471702@nixpkgs.nixlore.dev>
In-Reply-To: <81460.rc1434612569@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.rc1434612569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1572471702
X-GitHub-Login: vcunat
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

That should be in PR #304373
