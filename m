From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 07 Jul 2019 22:22:53 +0000
Message-ID: <58464.rc300888149@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc300855533@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc300855533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r300888149
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,167 @@
> [...]
> +          Wants = [ "network-online.target" ];
> +        };
> +        serviceConfig = {
> +          Type = "oneshot";
> +        };
> +      };
> +
> +      /* Fetch the ssh keys for root from Digital Ocean */

The `openstack-init` from `openstack-config.nix` uses `ec2-metadata-fetcher.nix`, which creates a service fetching metadata, which is picked up by the service defined in `ec2-data.nix` (which is imported).

This looks pretty similar to what we're trying to do here (and what we should do in `brightbox-image.nix` too, btw.)
