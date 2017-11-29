From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Wed, 29 Nov 2017 07:03:20 +0000
Message-ID: <32045.rc153706124@nixpkgs.nixlore.dev>
In-Reply-To: <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r153706124
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,86 @@
> [...]
> +      config = mkOption {
> +        type = types.lines;
> +        description = "Configuration to load.";
> +      };
> +
> +      extraArguments = mkOption {
> +        type = types.str;
> +        default = "";

Make this a list, like this: https://github.com/NixOS/nixpkgs/blob/898aedcc042f929ecc35ce73c2bba81e63077137/nixos/modules/services/misc/zookeeper.nix#L94-L99
