From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 20:43:36 +0000
Message-ID: <63241.rc294099512@nixpkgs.nixlore.dev>
In-Reply-To: <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294099512
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -43,6 +63,25 @@ let
> [...]
> +          type = with types; nullOr str;
> +          description = "Set the hostname inside the container. Not required if using Host networking.";
> +          default = null;
> +          example = "MyFancyDockerContainer";
> +        };
> +
> +        labels = mkOption {
> +          type = with types; listOf str;

Labels seem to require unique keys, so an attrset might be worth considering here as well.
