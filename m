From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: add extraInitrd option
Date: Sun, 19 Feb 2017 00:14:34 +0000
Message-ID: <22969.rc101905611@nixpkgs.nixlore.dev>
In-Reply-To: <22969.patch.9ed2846e046d@nixpkgs.nixlore.dev>
References: <22969@nixpkgs.nixlore.dev> <22969.patch.9ed2846e046d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22969#discussion_r101905611
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -267,6 +267,19 @@ in
>          '';
>        };
>  
> +      extraInitrd = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = /boot/extra_initrafms.gz;

The example needs to be quoted, otherwise the evaluator will try to actually read it.
