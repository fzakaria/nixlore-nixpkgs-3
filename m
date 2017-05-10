From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Wed, 10 May 2017 00:45:42 +0000
Message-ID: <25512.rc115634568@nixpkgs.nixlore.dev>
In-Reply-To: <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115634568
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -51,46 +51,55 @@ in
>          '';
>        };
>  
> +      motd = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;
> +        description = "Charybdis MOTD.";

As we're not managing any of the settings in the charybdis-config, we should inform the user here where the motd will be placed so that we can put it in this config.
