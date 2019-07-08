From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Mon, 08 Jul 2019 12:45:17 +0000
Message-ID: <58464.rc301072165@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc300855533@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc300855533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r301072165
X-GitHub-Login: eamsden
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

I made more than one attempt to use openstack to fetch metadata, and eventually settled on just using DigitalOcean's documented metdata service.
