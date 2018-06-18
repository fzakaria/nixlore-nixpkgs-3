From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkmanager: add extraConfig
Date: Mon, 18 Jun 2018 08:59:38 +0000
Message-ID: <42132.rc196007096@nixpkgs.nixlore.dev>
In-Reply-To: <42132.patch.3dc937f289c8@nixpkgs.nixlore.dev>
References: <42132@nixpkgs.nixlore.dev> <42132.patch.3dc937f289c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42132#discussion_r196007096
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -119,6 +121,14 @@ in {
>            to change network settings to this group.
>          '';
>        };
> +      
> +      extraConfig = mkOption {
> +        type = types.lines;
> +        default = '''';

This looks a bit funky. I'd do `""`.
