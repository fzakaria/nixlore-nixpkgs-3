From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 13:35:50 +0000
Message-ID: <85933.rc414580964@nixpkgs.nixlore.dev>
In-Reply-To: <85933.rc414545641@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.rc414545641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r414580964
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -58,7 +58,7 @@ let
>  
>          log-driver = mkOption {
>            type = types.str;
> -          default = "none";
> +          default = "journald";

`podman` will also write to stderr/stdout. 
I've updated the service definition with:
```
StandardOutput = "null";
StandardError = "null";
```

We'll leave logging entirely to `podman`.
