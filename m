From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Tue, 07 Jul 2020 17:35:46 +0000
Message-ID: <72354.rc451032447@nixpkgs.nixlore.dev>
In-Reply-To: <72354.rc429624834@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.rc429624834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r451032447
X-GitHub-Login: edolstra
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

We can probably also eliminate `copy_from_*` since it's only used in 3 places, which can be replaced by `machine.execute("cat ...")`.
