From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Fri, 07 Feb 2020 12:57:36 +0000
Message-ID: <76480.rc376376450@nixpkgs.nixlore.dev>
In-Reply-To: <76480.rc375316828@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev> <76480.rc375316828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#discussion_r376376450
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -161,11 +161,20 @@ let
> [...]
> +          '';
> +        };
>        };
>      };
>  
>    mkService = name: container: {
> -    wantedBy = [ "multi-user.target" ];
> +    wantedBy = [] ++ optional (container.enableOnBoot) "multi-user.target";

Good catch!
