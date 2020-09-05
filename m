From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Sat, 05 Sep 2020 14:13:55 +0000
Message-ID: <72354.rc483954857@nixpkgs.nixlore.dev>
In-Reply-To: <72354.rc429624834@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.rc429624834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r483954857
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -282,16 +308,50 @@ in
> [...]
> +      mkOption {
> +        default = true;
> +        type = types.bool;
> +        description =
> +          ''
> +            Share /tmp/shared with the host.
> +          '';
> +      };

> We can probably get rid of `coverage-data`. AFAIK we're not doing coverage runs in VMs anymore (and IIRC it was only used in some toy examples like the Quake 3 test anyway).

I updated the list in https://github.com/NixOS/nixpkgs/issues/72828, and filed https://github.com/NixOS/nixpkgs/pull/97231 removing the remaining `coverage-data` references - PTAL.
