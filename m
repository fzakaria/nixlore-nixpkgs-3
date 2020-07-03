From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Fri, 03 Jul 2020 18:45:37 +0000
Message-ID: <72354.rc449681022@nixpkgs.nixlore.dev>
In-Reply-To: <72354.rc429624834@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.rc429624834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r449681022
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

@erikarvstedt @edolstra can you provide some insight here?
