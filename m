From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 20:42:12 +0000
Message-ID: <63241.rc294099466@nixpkgs.nixlore.dev>
In-Reply-To: <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294099466
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -43,6 +63,25 @@ let
>          '';
>          };
>  
> +        hostname = mkOption {
> +          type = with types; nullOr str;
> +          description = "Set the hostname inside the container. Not required if using Host networking.";

This implies that `network != "host" -> hostname != null`, but given that the option didn't previously exist, I'm guessing that it's fine to fall back to Docker's own defaults. Perhaps clarify this?
