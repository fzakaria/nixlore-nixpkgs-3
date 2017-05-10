From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Wed, 10 May 2017 20:53:20 +0000
Message-ID: <25512.rc115849918@nixpkgs.nixlore.dev>
In-Reply-To: <25512.rc115634568@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.rc115634568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115849918
X-GitHub-Login: sh01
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

I've expanded the description to include the path to the MOTD file we're using.
This isn't really useful for use in ircd.conf, since charybdis doesn't allow MOTD location to be configured there, but is still good to include for users who'd rather write the file themselves rather than letting nix manage it.
