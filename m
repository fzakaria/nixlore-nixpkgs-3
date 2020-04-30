From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Thu, 30 Apr 2020 22:40:24 +0000
Message-ID: <85933.rc418329202@nixpkgs.nixlore.dev>
In-Reply-To: <85933.rc418103576@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.rc418103576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r418329202
X-GitHub-Login: adisbladis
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

Very good point. Maybe we should simply always set the proxy env vars regardless of backend?
