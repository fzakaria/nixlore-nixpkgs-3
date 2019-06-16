From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 21:00:25 +0000
Message-ID: <63241.rc294100070@nixpkgs.nixlore.dev>
In-Reply-To: <63241.rc294099512@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.rc294099512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294100070
X-GitHub-Login: duckfullstop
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

Resolved in 35b9985
