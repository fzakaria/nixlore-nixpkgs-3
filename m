From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 01 May 2020 00:22:46 +0000
Message-ID: <85933.rc418360233@nixpkgs.nixlore.dev>
In-Reply-To: <85933.rc418103576@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.rc418103576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r418360233
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -205,24 +208,27 @@ let
> [...]
> +        ${cfg.backend} load -i ${container.imageFile}
>          ''}
>        '';
> -    postStop = "docker rm -f ${name} || true";
> -        
> +    postStop = "${cfg.backend} rm -f ${name} || true";
> +
>      serviceConfig = {

SGTM.
