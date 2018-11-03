From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sat, 03 Nov 2018 12:52:07 +0000
Message-ID: <49687.rc230554190@nixpkgs.nixlore.dev>
In-Reply-To: <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230554190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -20,13 +29,27 @@ in {
> [...]
> +      '';
> +    };
> +
>      extraPackages = mkOption {
>        type = with types; listOf package;
>        default = with pkgs; [
> -        xwayland dmenu
> +        xwayland rxvt_unicode dmenu

`rxvt_unicode` is needed for use with stock config. See `${pkgs.sway-beta}/etc/sway/config`
