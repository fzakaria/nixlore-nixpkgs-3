From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 04 Oct 2018 20:25:06 +0000
Message-ID: <47159.rc222815045@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r222815045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,463 @@
> [...]
> +          The full path to a file that contains the admin's password.
> +        '';
> +      };
> +
> +      extraTrustedDomains = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = ''

Would it not make sense to also put `extraTrustedDomains` into `services.nginx.virtualHosts.<hostname>.serverAliases`?
At least this is what I would expected this option do.
