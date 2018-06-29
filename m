From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox: Adds more options to virtualbox-image.nix
Date: Fri, 29 Jun 2018 23:39:59 +0000
Message-ID: <42699.rc199302582@nixpkgs.nixlore.dev>
In-Reply-To: <42699.patch.2e13eb1f5225@nixpkgs.nixlore.dev>
References: <42699@nixpkgs.nixlore.dev> <42699.patch.2e13eb1f5225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42699#discussion_r199302582
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -17,12 +17,40 @@ in {
> [...]
> +        type = types.int;
> +        default = 1536;
> +        description = ''
> +          The amount of RAM the VirtualBox appliance can use in MiB.
> +        '';
> +      };
> +      vmDerivationName = mkOption {
> +        type = types.string;

These should all be `types.str` instead
