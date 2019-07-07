From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 07 Jul 2019 10:17:53 +0000
Message-ID: <58464.rc300859692@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc300855533@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc300855533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r300859692
X-GitHub-Login: arianvp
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

No not really.  They all are very specific to their platforms and I'm not sure how I could get a lot of code reuse out of them
